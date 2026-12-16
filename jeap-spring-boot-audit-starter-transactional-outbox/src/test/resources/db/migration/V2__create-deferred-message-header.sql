CREATE TABLE deferred_message_header
(
    deferred_message_id bigint       NOT NULL,
    header_index        integer      NOT NULL,
    header_name         varchar(255) NOT NULL,
    header_value        bytea,
    PRIMARY KEY (deferred_message_id, header_index),
    FOREIGN KEY (deferred_message_id) REFERENCES deferred_message (id) ON DELETE CASCADE
);
