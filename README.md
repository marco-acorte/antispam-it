# antispam-it

*Read this in other languages: [Italian](README.it.md)*

lists to spam a lot of rubbish ... hand-curated to fight spammers harassing poor mailboxes .it #spamrevenge

- Currently blocking **1634** domains. Last Update: **gio, 31 dic 2026 11:07:37 UTC**
- Currently blocking **215** emails.
- Currently blocking **589947** IP addresses.

Current system version: **1.2.0**. See [roadmap](docs/roadmap.md) for upcoming features and updates.

Strictly blocks advertisements networks, malwares, spams, statistics & trackers included in phishing/malware/spam/scam campaign harassing poor italian (domain.it) mailboxes. Manually verified, and is updated regularly.

the lists are:

- [antispam-it.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-it.txt) (DNSBL to be used as mail client filters or server filters)
- [antispam-it.hosts](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-it.hosts) (hosts file to be used as DNS resolver)
- [antispam-it.json](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-it.json) (json file to be used in your applications)
- [antispam-it.csv](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-it.csv) (csv file to be used in your applications)
- [ip-to-ban.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/ip-to-ban.txt) (ip list for firewall blocklist)
- [antispam-emails.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-emails.txt) (full emails addresses to block, also added to the spamassassin-blocklist.txt)
- [spamassassin-blocklist.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/spamassassin-blocklist.txt) (rules already prepared to be added to /etc/mail/spamassassin/local.cf)
- [outlook-blocklist.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/outlook-blocklist.txt) (rules already prepared to be added to MS Outlook)
- [antispam-pec-it.txt](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-pec-it.txt) (full PEC emails addresses to block)
- [antispam-it.sieve](https://raw.githubusercontent.com/marco-acorte/antispam-it/main/antispam-it.sieve) (sieve script to be used in your mail server)

## How to use

You can use the antispam-it project to block spam emails by adding bad domains to your email client or server.
more details in the [how to use](docs/how-to-use.md) document.
For IP blocklist management with iptables/ipset, see the [IP blocklist guide](docs/how-to-use-ip-blocklists.md).

## 💖 Support development

### Do you like this project? Support it by donating

- Liberapay: [Donation](https://liberapay.com/acor3/donate)
- Buy me a coffee: [Donation](https://buymeacoffee.com/marcoacorte)
- PayPal: [Donation](https://www.paypal.com/donate?business=4RXVK5TKS3YT2&currency_code=EUR)

If you like the project and you can benefit from it, leave a ⭐ (top right) and become a [stargazer](https://github.com/marco-acorte/antispam-it/stargazers)! Thanks for your support!

Antispam-it is open source software licensed under the [GNU GENERAL PUBLIC LICENSE](LICENSE) license.

The project is developed by [Marco Acorte](https://marcoacorte.com) and is available on [GitHub](https://github.com/marco-acorte/antispam-it).

The project and its contents are included also in these awesome projects:

- [Hagezi, DNS-Blocklists: For a better internet - keep the internet clean!](https://hagezi-mirror.dnsbunker.org/)
- [NoTracking, Automatically updated, moderated and optimized lists for blocking ads, trackers, malware and other garbage](https://github.com/notracking/hosts-blocklists)

## Roadmap

You can read the detailed roadmap in [the roadmap document](docs/roadmap.md)

## False positives

If a legitimate service is blocked, [open an issue](https://github.com/marco-acorte/antispam-it/issues/new?template=blocklist-removal.yml) with the affected hostname, list format and a brief description of the service. Omit private URLs, account details and query logs.

## License

This project is licensed under the [GNU GENERAL PUBLIC LICENSE](LICENSE).
