Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qG79t-0000lp-FD
	for mharc-grub-devel@gnu.org; Sun, 02 Jul 2023 20:11:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qG79r-0000k1-BZ
 for grub-devel@gnu.org; Sun, 02 Jul 2023 20:11:11 -0400
Received: from mail.valdk.tel ([2a02:e00:ffe7:c::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qG79p-0000NG-BD
 for grub-devel@gnu.org; Sun, 02 Jul 2023 20:11:11 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F00B8BDE9E7
 for <grub-devel@gnu.org>; Mon,  3 Jul 2023 03:10:55 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1688343058;
 h=from:subject:date:message-id:to:mime-version:content-type:
 content-language; bh=yEy5ur6fFms49hgcyGq3sqwZgDnjNydqc4Y89H5s04E=;
 b=faeDbCafp7gXeRHEIZcSYC0WfxkWGfRcM8Lgc8mWMvuumPOOXAbSZjG1dbYbrbZZ9JHip1
 II0usYMMzeQd7i/928X8Z16jUmFREXdi4wN+u8SaPXoHd7DkX64eApCIK+6B6VJuM9/1K1
 HCm6IMfwtbIzNlQdQo1gzZWgT0rKKiYNwLFGOtKGJjC0HCZyTQgh31fcEF7ea+rcZ4asnn
 lmj7buPfOVzuA6ZVuD3ifQ9UuKAO6BBD2imlHBzQbVUPCN1O1y+o5taP3Qu6aStw6VC2kb
 C1d/JWT16z4kLm/sZwlNFIEavmIjZkuGeRH6PaW+7MKy2lHgdcrM5A23oG+q3Q==
Message-ID: <d42a11fa-2a59-b5e7-08b1-d2c60444bb99@valdikss.org.ru>
Date: Mon, 3 Jul 2023 03:10:51 +0300
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; rv:78.5.0) Gecko/20100101,
 Thunderbird/78.5.0
Content-Language: en-US, ru-RU
To: grub-devel@gnu.org
From: ValdikSS <iam@valdikss.org.ru>
Subject: Slow x86 BIOS load with certain partition CHS values
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------MUIf302eHiTlKb5kaDPkOcAG"
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=2a02:e00:ffe7:c::2;
 envelope-from=iam@valdikss.org.ru; helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 03 Jul 2023 00:11:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------MUIf302eHiTlKb5kaDPkOcAG
Content-Type: multipart/mixed; boundary="------------Cr3FydQWRecWgML7o1JgliN7";
 protected-headers="v1"
From: ValdikSS <iam@valdikss.org.ru>
To: grub-devel@gnu.org
Message-ID: <d42a11fa-2a59-b5e7-08b1-d2c60444bb99@valdikss.org.ru>
Subject: Slow x86 BIOS load with certain partition CHS values

--------------Cr3FydQWRecWgML7o1JgliN7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGVsbG8gbGlzdCwNCg0KSSBub3RpY2VkIHRoYXQgR1JVQiAyLjA2IG1lbnUgYW5kIExpbnV4
IGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQgdGltZXMgYXJlIA0KZ3JlYXRseSBpbmZsdWVuY2Vk
IGJ5IHRoZSAibGFzdCBzZWN0b3IiIGRhdGEgaW4gdGhlIGZpcnN0IHBhcnRpdGlvbiANCmVu
dHJ5IChieXRlIDB4MDYgaW4gTUJSIHBhcnRpdGlvbiBlbnRyeSwgb2Zmc2V0IDB4MWM0IGZy
b20gdGhlIGJlZ2lubmluZyANCm9mIHRoZSBkaXNrIGZvciB0aGUgZmlyc3QgcGFydGl0aW9u
KSBvbiBteSBXWVNFIEMxMExFIHg4NiB0aGluIGNsaWVudCANCigzMi1iaXQgVklBIEVkZW4g
RXN0aGVyIHdpdGggUGhvZW5peCBiaW9zLCBmcm9tIDIwMDgpLg0KDQpGcmVzaCBEZWJpYW4g
MTIgaW5zdGFsbGF0aW9uIHRha2VzIGFib3V0IDUgc2Vjb25kcyB0byBzaG93IEdSVUIgbWVu
dSANCihHUlVCIGxvYWRpbmcuLi4gZm9yIDUgc2Vjb25kcyksIHRoZSBrZXJuZWwgKDQuNSBN
QikgaXMgbG9hZGVkIGluIDI3IA0Kc2Vjb25kcywgYW5kIGluaXRyZCB0YWtlcyBhZ2VzIHRv
IGxvYWQuDQoNCkhvd2V2ZXIsIGlmIEkgdXNlIGdkaXNrIHNvZnR3YXJlIHRvIHBlcmZvcm0g
TUJS4oaSR1BU4oaSTUJSIHBhcnRpdGlvbiB0YWJsZSANCnR5cGUgY29udmVyc2lvbiwgd2l0
aG91dCB0b3VjaGluZyBhbnkgcGFydGl0aW9ucyBwZXIgc2UsIEdSVUIgc3BlZWRzIHVwIA0K
YnkgYW4gb3JkZXIgb2YgbWFnbml0dWRlOiB0aGUgbWVudSBpcyBzaG93biBpbnN0YW50bHkg
YW5kIHRoZSBrZXJuZWwgaXMgDQpsb2FkZWQgdW5kZXIgMyBzZWNvbmRzLCBpbml0cmQgdGFr
ZXMgYWJvdXQgOCBzZWNvbmRzLg0KDQpTZXZlcmFsIGhvdXJzIG9mIGRlYnVnZ2luZyByZXN1
bHRlZCBpbiB0aGUgZm9sbG93aW5nIG9ic2VydmF0aW9uczoNCg0KMS4gTXkgQklPUyByZXR1
cm5zIHNvbWUgc3RyYW5nZSBDL0gvUyB2YWx1ZXMgaW4gaW50MTNoLCBpbmZsdWVuY2VkIGJ5
IA0KImxhc3Qgc2VjdG9yIiBkYXRhIGluIHRoZSBmaXJzdCBwYXJ0aXRpb24gZW50cnkgb2Yg
TUJSLiBXaXRoIHN0b2NrIA0KRGViaWFuIE1CUiBpdCdzIDMwMS8yNTUvMiwgd2l0aCBNQlLi
hpJHUFTihpJNQlIgaXQncyA0ODAvMjU1LzYzLg0KDQpEZWJpYW4ncyBNQlIgY29udGFpbiA0
LzQvMSBDSFMgc3RhcnQsIDI1NS8yNTQvMTk0IENIUyBlbmQuDQpDb252ZXJ0ZWQgTUJSIGNv
bnRhaW4gMS8wLzEgQ0hTIHN0YXJ0LCAyNTUvMjU0LzI1NSBDSFMgZW5kLg0KDQpJcyB0aGlz
IGEgQklPUyBidWcsIG9yIHNvbWUga2luZCBvZiBxdWlyaz8gSSBkb24ndCBzZWUgdGhpcyBi
ZWhhdmlvciBvbiANClNlYUJJT1MgaW4gcWVtdS4gRG9lcyBEZWJpYW4gaW5zdGFsbGVyIGZp
bGwgTUJSIGNvcnJlY3RseT8gRG9lcyBnZGlzayANCmZpbGwgaXQgY29ycmVjdGx5Pw0KDQoy
LiBTbG93IGxvYWRpbmcgdGltZXMgYXJlIGR1ZSB0byBsb3cgc2VjdG9yIHZhbHVlIHdpdGgg
c3RvY2sgTUJSLiBHUlVCIA0KaXMgZm9yY2VkIHRvIHJlYWQgb25seSAyIHNlY3RvcnMgYXQg
YSB0aW1lLg0KDQozLiBHUlVCIG9iZXlzIENIUyBsYXlvdXQgZXZlbiBpZiBMQkEgdmlhIElC
TS9NUyBJTlQxMyBFeHRlbnNpb25zIGlzIA0KdXNlZC4gTXkgQklPUyBzdXBwb3J0cyBJTlQx
MyBleHRlbnNpb25zIGFuZCB0aGUgcmVhZHMgYXJlIHBlcmZvcm1lZCANCnVzaW5nIGl0LCBi
dXQgR1JVQiBzdGlsbCByZWFkcyBieSAyIHNlZ21lbnRzLg0KDQpncnViLWNvcmUvZGlzay9p
Mzg2L3BjL2Jpb3NkaXNrLmMsIGZ1bmN0aW9uIGdydWJfYmlvc2Rpc2tfb3BlbiBjb250YWlu
cyANCnRoZSBmb2xsb3dpbmcgbG9naWMgZm9yIEhERDoNCg0KaWYgKGdydWJfYmlvc2Rpc2tf
Z2V0X2Rpc2tpbmZvX3N0YW5kYXJkKCkgIT0gMCkgLyogaWYgaXQgZmFpbHMgKi8gew0KICAg
aWYgKGRhdGEtPmZsYWdzICYgR1JVQl9CSU9TRElTS19GTEFHX0xCQSkgew0KICAgICBkYXRh
LT5zZWN0b3JzID0gNjM7DQogICAgIGRhdGEtPmhlYWRzID0gMjU1Ow0KICAgICAuLi4NCiAg
IH0NCn0NCg0KVGhhdCBtZWFucyBpdCByZXdyaXRlcyB0aGUgdmFsdWUgZm9yIExCQSBvbmx5
IGlmIENIUyBmdW5jdGlvbiBmYWlscy4gDQpTaG91bGRuJ3QgTEJBIG1vZGUgaWdub3JlIENI
UyB2YWx1ZXMgYW5kIHJlYWQgYXMgbWFueSBhcyBwb3NzaWJsZT8gSXMgDQp0aGlzIGEgR1JV
QiBidWc/DQpJJ3ZlIGNoYW5nZWQgdGhlIGZ1bmN0aW9uIHRvIGFsd2F5cyByZXdyaXRlIGRh
dGEgZm9yIExCQSB0byA2NCAobm90IDYzKSANCnNlY3RvcnMsIHRvIGZpbGwgdGhlIHdob2xl
IHNlZ21lbnQgaW4gYSBzaW5nbGUgcmVhZCwgYW5kIGl0IHNlZW0gdG8gd29yayANCmZpbmUu
IFdpdGggNjMgc2VjdG9ycyBHUlVCIHJlYWRzIDYzIHNlY3RvcnMsIHRoZW4gMSBzZWN0b3Is
IHRoZW4gNjMgDQpzZWN0b3JzLCB0aGVuIDEgc2VjdG9yIGFnYWluLCB3aGljaCBkZWNyZWFz
ZXMgdGhlIHBlcmZvcm1hbmNlLCBidXQgbm90IA0KYnkgbXVjaC4NCg0KDQpQLlMuIG5hdGl2
ZWRpc2sgZG9lc24ndCBoYXZlIGFueSBwZXJmb3JtYW5jZSBwcm9ibGVtcy4NClRoYW5rcy4N
Cg==

--------------Cr3FydQWRecWgML7o1JgliN7--

--------------MUIf302eHiTlKb5kaDPkOcAG
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEMiogvXcpmS32v71gXNcgLu+I93IFAmSiEgsFAwAAAAAACgkQXNcgLu+I93IH
5A/9HsCbZC8IB+z+ig80+0Mq7MtHh9XXl2P/O+W+EgSSLP1iX3vMcs48jNRaxYzCdMllqzq57MFq
hAXdzh0Z8CSgCUgncoS2qEEevKZ+30SyiDuA5W3ABTSb5VDRjyyPvKE0rN0eOUe1puehlD1k+ShF
PYuVuq7hfbPXUESMRaxPkXixxTVWDuq+JA6yHOFsn1ie6Db9fmcR2gWC/bGVpU0mIMBFB4CKE7ik
iPYSqTTAzy/xTEzitFL20z6oNgw2T25rkBn4Z7vndgLBoBsl7RXy7/iXj6EQTSpfiRHsNVIbZpXx
npCIMPkalmENk/74qvxjUAkZiZu1lO2T4NOEsP64AxgukPXzDCHaHmtkxaREoG1D95478Of6p3nL
ih8oY5vBmgfDrM8GQRr6F79PWjYe4vu2VklRXrLsD+VjBmHOAJ0FxUaR4ONvgIfdQi1e9iaES2ay
UUL8ipeCTntqNaHf2qsjm6yp/wThRzUvsNqvBRvoG2QVzin9MX1W/bLJb8SPFVnOh+ybXKsgP0vA
gxfuW0Ep6W7gA6XUsuwPzAAxftAH1SnJGA0Ju6rA7Po72fGVT58RTZLILvbksylddafa5uxmSrz1
u1rr3mK7p76nAw8oyWwoLRO8+FdUY32iw5rXio0Bv60WpXk1VJ0dnNDC6Ydai+odLP/M5CA/GfqD
Yw4=
=z78h
-----END PGP SIGNATURE-----

--------------MUIf302eHiTlKb5kaDPkOcAG--

