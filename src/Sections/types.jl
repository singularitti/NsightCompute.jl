using Base: @kwdef

const Maybe{T} = Union{T,Nothing}

@kwdef struct CollectionFilter
    CollectionScopes::Maybe{String} = nothing
end

@kwdef struct FilterDef
    MinArch::Maybe{String} = nothing
    MaxArch::Maybe{String} = nothing
    CollectionFilter::Maybe{CollectionFilter} = nothing
end

@kwdef struct Option
    Name::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
end

@kwdef struct Metric
    Label::Maybe{String} = nothing
    Name::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
    Options::Maybe{Vector{Option}} = nothing
end

# Wrapper to handle the `Metrics { Metrics { ... } }` nesting
@kwdef struct MetricsWrapper
    Metrics::Maybe{Vector{Metric}} = nothing
end

@kwdef struct MetricDefinition
    Name::Maybe{String} = nothing
    Expression::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
end

# Wrapper to handle the `MetricDefinitions { MetricDefinitions { ... } }` nesting
@kwdef struct MetricDefinitionsWrapper
    MetricDefinitions::Maybe{Vector{MetricDefinition}} = nothing
end

@kwdef struct Axis
    Label::Maybe{String} = nothing
end

@kwdef struct CyclesPerSecondMetric
    Label::Maybe{String} = nothing
    Name::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
    Options::Maybe{Vector{Option}} = nothing
end

@kwdef struct ValuePerCycleMetric
    Label::Maybe{String} = nothing
    Name::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
    Options::Maybe{Vector{Option}} = nothing
end

@kwdef struct ValueCyclesPerSecondExpression
    ValuePerCycleMetrics::Maybe{Vector{ValuePerCycleMetric}} = nothing
    CyclesPerSecondMetric::Maybe{CyclesPerSecondMetric} = nothing
end

@kwdef struct PeakWork
    ValueCyclesPerSecondExpression::Maybe{ValueCyclesPerSecondExpression} = nothing
end

@kwdef struct PeakTraffic
    ValueCyclesPerSecondExpression::Maybe{ValueCyclesPerSecondExpression} = nothing
end

@kwdef struct RooflineOptions
    Label::Maybe{String} = nothing
end

@kwdef struct Roofline
    PeakWork::Maybe{PeakWork} = nothing
    PeakTraffic::Maybe{PeakTraffic} = nothing
    Options::Maybe{RooflineOptions} = nothing
end

@kwdef struct AchievedMetric
    Label::Maybe{String} = nothing
    Name::Maybe{String} = nothing
    Filter::Maybe{FilterDef} = nothing
    Options::Maybe{Vector{Option}} = nothing
end

@kwdef struct AchievedTraffic
    Metric::Maybe{AchievedMetric} = nothing
end

@kwdef struct AchievedWork
    ValueCyclesPerSecondExpression::Maybe{ValueCyclesPerSecondExpression} = nothing
end

@kwdef struct AchievedValues
    AchievedWork::Maybe{AchievedWork} = nothing
    AchievedTraffic::Maybe{AchievedTraffic} = nothing
    Options::Maybe{RooflineOptions} = nothing
end

@kwdef struct RooflineChart
    Label::Maybe{String} = nothing
    AxisIntensity::Maybe{Axis} = nothing
    AxisWork::Maybe{Axis} = nothing
    Rooflines::Maybe{Vector{Roofline}} = nothing
    AchievedValues::Maybe{Vector{AchievedValues}} = nothing
end

@kwdef struct ChartItem
    RooflineChart::Maybe{RooflineChart} = nothing
end

# This wrapper is added to correctly model the structure `Items { RooflineChart { ... } }`
@kwdef struct ItemsWrapper
    RooflineChart::Maybe{RooflineChart} = nothing
end

@kwdef struct Body
    DisplayName::Maybe{String} = nothing
    # The `Items` field now correctly points to the wrapper struct
    Items::Maybe{ItemsWrapper} = nothing
end

@kwdef struct SetItem
    Identifier::Maybe{String} = nothing
end

# --- The Root Type for the Entire File ---

@kwdef struct ProfilerReport
    Identifier::String # A root identifier is rarely optional, keep as required.
    DisplayName::Maybe{String} = nothing
    Extends::Maybe{String} = nothing
    Description::Maybe{String} = nothing
    Order::Maybe{Int} = nothing
    Sets::Maybe{Vector{SetItem}} = nothing
    Filter::Maybe{FilterDef} = nothing
    Metrics::Maybe{MetricsWrapper} = nothing
    MetricDefinitions::Maybe{MetricDefinitionsWrapper} = nothing
    Body::Maybe{Body} = nothing
end
