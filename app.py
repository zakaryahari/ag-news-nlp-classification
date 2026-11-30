"""Placeholder UI to verify the Streamlit service; no classifier yet."""
import streamlit as st

st.set_page_config(page_title="NewsClassifier AI", page_icon="📰")
st.title("NewsClassifier AI")
st.caption("AG News • NLP • RNN / LSTM / GRU")
st.info("Development environment ready. The classifier will be integrated after training.")
st.text_input("Article title")
st.text_area("Article description")
st.button("Classify article", disabled=True)
