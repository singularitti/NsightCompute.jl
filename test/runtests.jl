using JSON: JSON
using NsightCompute.Sections: ProfilerReport, jsonify
using Test

@testset "Section JSON" begin
    section = """
    Identifier: "001"
    Order: 2
    Metrics {
        Metrics {
            Name: "first"
        }
        Metrics {
            Name: "second"
        }
    }
    """
    pretty = jsonify(section)
    compact = jsonify(section; pretty=false)
    @test occursin('\n', pretty)
    @test !occursin('\n', compact)
    @test JSON.parse(pretty) == JSON.parse(compact)

    report = JSON.parse(compact, ProfilerReport)
    @test report.Identifier == "001"
    @test report.Order == 2
    @test isnothing(report.DisplayName)
    @test [metric.Name for metric in report.Metrics.Metrics] == ["first", "second"]
    @test JSON.parse(JSON.json(report), ProfilerReport).Metrics.Metrics[2].Name == "second"
end
