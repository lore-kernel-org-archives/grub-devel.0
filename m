Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OfTDY-00049n-Ca
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 03:44:20 -0400
Received: from [140.186.70.92] (port=42266 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OfTDV-00048M-La
	for grub-devel@gnu.org; Sun, 01 Aug 2010 03:44:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OfTDU-0004TH-Cm
	for grub-devel@gnu.org; Sun, 01 Aug 2010 03:44:17 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:48403)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OfTDT-0004Sq-LT
	for grub-devel@gnu.org; Sun, 01 Aug 2010 03:44:16 -0400
Received: from yves.private.network (unknown [88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 63B7A4C8105
	for <grub-devel@gnu.org>; Sun,  1 Aug 2010 09:44:09 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/signed; boundary=Apple-Mail-1--453746242;
	protocol="application/pkcs7-signature"; micalg=sha1
Date: Sun, 1 Aug 2010 09:44:07 +0200
Message-Id: <E6FC4B72-4841-4D68-9DE8-FA12BD7F78FF@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Mime-Version: 1.0 (Apple Message framework v1077)
X-Mailer: Apple Mail (2.1077)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Found a regression
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Aug 2010 07:44:19 -0000


--Apple-Mail-1--453746242
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii

Hi,

i have found a regression in the current mainline.

I have set pager=3D1 and i do a ls -l then i use space to advance line =
by line. After several lines i have a "null pointer exception". You can =
see a snapshot here:
http://img.skitch.com/20100801-cbqpq3qj8x4xjcbb6naj5ifcm.png

It works if i list all the partitions by page (using return).

Regards,
Yves Blusseau


--Apple-Mail-1--453746242
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIFmzCCBZcw
ggN/oAMCAQICAwipTTANBgkqhkiG9w0BAQUFADB5MRAwDgYDVQQKEwdSb290IENBMR4wHAYDVQQL
ExVodHRwOi8vd3d3LmNhY2VydC5vcmcxIjAgBgNVBAMTGUNBIENlcnQgU2lnbmluZyBBdXRob3Jp
dHkxITAfBgkqhkiG9w0BCQEWEnN1cHBvcnRAY2FjZXJ0Lm9yZzAeFw0xMDA1MTgxMjQzNThaFw0x
MDExMTQxMjQzNThaMHYxGDAWBgNVBAMTD0NBY2VydCBXb1QgVXNlcjEhMB8GCSqGSIb3DQEJARYS
Ymx1c3NlYXVAemV0YW0ub3JnMTcwNQYJKoZIhvcNAQkBFihlM2M5MWEwNDg0NmRiMzhhMGYxM2M1
MTA3NWEyYTExNzU5M2U1OWUzMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAzwE0mL2n
dfVY81Z2+hPklp/4D5Hill2i/jlvmvA8LKVPSOmGhGOAGg+RHrPuBalHSEqidIp328kUlsyIkZmP
rDHov/ltgBATPd9N6fSE2Yw+h+1EZAbM/y0c7YU2x4RfNWqz4RSDvDQlYX8WP/hAj8viExnsYFYK
HHECjWYwRJLVdQmI+BWz6Ld9bHtrTua72KXGcYVMiNg81EjIwPp53vlcZBAweH5nAqza51NMFmoS
YeOD4viXWryEx733sMoTQP3WTr3STNqSlpN9w4Myh4L0ZxJg1RI+UDhUUJcFqndLza/S+zeLV47b
J/nWx2Zy92h1x0rKj5hqIEGKa/PCOwIDAQABo4IBKTCCASUwDAYDVR0TAQH/BAIwADBWBglghkgB
hvhCAQ0ESRZHVG8gZ2V0IHlvdXIgb3duIGNlcnRpZmljYXRlIGZvciBGUkVFIGhlYWQgb3ZlciB0
byBodHRwOi8vd3d3LkNBY2VydC5vcmcwQAYDVR0lBDkwNwYIKwYBBQUHAwQGCCsGAQUFBwMCBgor
BgEEAYI3CgMEBgorBgEEAYI3CgMDBglghkgBhvhCBAEwMgYIKwYBBQUHAQEEJjAkMCIGCCsGAQUF
BzABhhZodHRwOi8vb2NzcC5jYWNlcnQub3JnMEcGA1UdEQRAMD6BEmJsdXNzZWF1QHpldGFtLm9y
Z4EoZTNjOTFhMDQ4NDZkYjM4YTBmMTNjNTEwNzVhMmExMTc1OTNlNTllMzANBgkqhkiG9w0BAQUF
AAOCAgEAc8ztRvEEO3aQHvQIvzJQ0H8WVPnLWyLTN9K8qrqw232/YYywHvqddSzlhD3EZWuCHuj8
q9MbeMd1QkyoJVeFYMVFAZHxghaxZsmQ58KSwPBhDVZOUSgZPsq9hcwmVAEbWra0NgBUUvV7h/cB
oiMazHKq+S5G0ZLKDxvP30CoxU72tstiIY9FF21uY93jmRXqWjFwV9+FLCgq6e9X5iESc6idTGQX
JrQ/1b+hCB+I+O4rAZJslsonQCy+hAkkxO7wWNvBaSPYJ6aXdmP7VbLJq4lY7/SeNhwSfXNyqv10
FIPWiGzWJSiZkvcHjNqFqAeyEI2r8zt1D3V5P8TkfUJA2fDq1jKXLIJAQUU+CZKqjWmrKNIVTRxr
Z9qKZwcoFQ5w0aXIFpt7PQHCMet8yG0/E08ENxSf/zK4N3p6uhyDEmt5Z/IEnmsPEvhk7oKOq2mk
ELtkP7yd8fveRubN1bfzuZkp9rZOTbJJ+8LRmU04xf0+lzfaAvvQA7DfbiLw2eo0Gn43CFluCU+V
t/xJWR5VaSg2DpTL5JoXB+16SenpGf3qC8qObmWXTzepVrF6828qq0FjkcDXfWX6hoDzlt9uxFG7
pbIMaq70dPTbxpj82Wd5qackugrbZEOrDi+BMKJKLyEXEBvWDjoJWOUo7ITt1XUU7HxHLlVkVEd0
ZfanwxgxggMzMIIDLwIBATCBgDB5MRAwDgYDVQQKEwdSb290IENBMR4wHAYDVQQLExVodHRwOi8v
d3d3LmNhY2VydC5vcmcxIjAgBgNVBAMTGUNBIENlcnQgU2lnbmluZyBBdXRob3JpdHkxITAfBgkq
hkiG9w0BCQEWEnN1cHBvcnRAY2FjZXJ0Lm9yZwIDCKlNMAkGBSsOAwIaBQCgggGHMBgGCSqGSIb3
DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTEwMDgwMTA3NDQwOFowIwYJKoZIhvcN
AQkEMRYEFON9ke7qRXjkZI6mC7FEUUWDwS/lMIGRBgkrBgEEAYI3EAQxgYMwgYAweTEQMA4GA1UE
ChMHUm9vdCBDQTEeMBwGA1UECxMVaHR0cDovL3d3dy5jYWNlcnQub3JnMSIwIAYDVQQDExlDQSBD
ZXJ0IFNpZ25pbmcgQXV0aG9yaXR5MSEwHwYJKoZIhvcNAQkBFhJzdXBwb3J0QGNhY2VydC5vcmcC
AwipTTCBkwYLKoZIhvcNAQkQAgsxgYOggYAweTEQMA4GA1UEChMHUm9vdCBDQTEeMBwGA1UECxMV
aHR0cDovL3d3dy5jYWNlcnQub3JnMSIwIAYDVQQDExlDQSBDZXJ0IFNpZ25pbmcgQXV0aG9yaXR5
MSEwHwYJKoZIhvcNAQkBFhJzdXBwb3J0QGNhY2VydC5vcmcCAwipTTANBgkqhkiG9w0BAQEFAASC
AQADBYW8sqiU4tLeaO9q7jP7JQqVwUSwz5ikC035CAjbvRCusw2JjXKCSGR0eUtfv9oWYHPGhTGG
BMt+Zjn1Le8PQgeLt6i9rYZu8z+F2XDJ9fLXDsDIQjPqvbmzZUUJctz1v45FGxF2XQe8+eEhCBEf
PKy59m1LDmuqjVoTQBzFzrJP8oCbzK/HOwh6aZrzXvMoXi8opzLOnhOlrYHiJ0z+WdSv21UBcJro
UnFU4c/nJdnDjBuKjz/YWmWhbFhADFugu272V6iJ7udee+ctRtcHrKA/nCUX0qLxvmr8eGCtwAos
ch9rgyiiss/vEOaR/bEqaS2yzRheEWeGpgTqbGd/AAAAAAAA

--Apple-Mail-1--453746242--

