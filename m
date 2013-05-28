Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UhLSq-0001gj-TD
	for mharc-grub-devel@gnu.org; Tue, 28 May 2013 11:05:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35333)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UhLSh-0001eu-Ga
	for grub-devel@gnu.org; Tue, 28 May 2013 11:05:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UhLSd-0007dD-KH
	for grub-devel@gnu.org; Tue, 28 May 2013 11:05:19 -0400
Received: from mail-lb0-f172.google.com ([209.85.217.172]:64914)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UhLSd-0007cw-80
	for grub-devel@gnu.org; Tue, 28 May 2013 11:05:15 -0400
Received: by mail-lb0-f172.google.com with SMTP id p10so7877873lbi.3
	for <grub-devel@gnu.org>; Tue, 28 May 2013 08:05:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=x7fkNyuXt4RPzqR3ipO7Z1ZEHuVqnV43qWCSjd1vvUo=;
	b=DXr5bXHYdooqp5hggDp5Er0hnpWLUl2+2U/Mmtta63gkNl5tYAilUd4U1ihEc+IEV7
	rSsNdKVq7gAsY4mzD5dbox93eeA6n1WO/DrrpCYNoE8+ptjez7CbbL55GCiwijpXpyz7
	OvZvcLPJfV+NKI0udskjN9+cl8zmjOOWI8DZ5vL7V/Mq9o1hoUBPtu//TR04Ofy8VlZr
	2DN6akaP2MgDDWH2QRRtY0w+ROVDeBdu4bNtlHk/r74zcwEm+zbdJF+eSfqc/OUw3TwE
	mD+691aaMiOXYS61G9oNd5JgiEvOvVIB0Dfk6VvmWZm5ydOhvruW6TIdBcFhwBB8KiTE
	zPDQ==
X-Received: by 10.152.28.233 with SMTP id e9mr16930439lah.41.1369753513670;
	Tue, 28 May 2013 08:05:13 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id
	g10sm14006812lag.10.2013.05.28.08.05.12 for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 28 May 2013 08:05:13 -0700 (PDT)
Date: Tue, 28 May 2013 19:05:11 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Phillip Susi <psusi@ubuntu.com>
Subject: Re: Should LDM check be less aggressive?
Message-ID: <20130528190511.4a285c9a@opensuse.site>
In-Reply-To: <51A4C07F.7000304@ubuntu.com>
References: <20121121065833.7497e7e8@opensuse.site>
	<50FC6882.3030703@gmail.com>
	<20130121225030.0f98e9b8@opensuse.site>
	<51A4C07F.7000304@ubuntu.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.172
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Vladimir =?UTF-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 May 2013 15:05:27 -0000

LS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0KSGFzaDogU0hBMQ0KDQrQkiBUdWUs
IDI4IE1heSAyMDEzIDEwOjM0OjM5IC0wNDAwDQpQaGlsbGlwIFN1c2kgPHBzdXNpQHVidW50dS5j
b20+INC/0LjRiNC10YI6DQoNCj4gLS0tLS1CRUdJTiBQR1AgU0lHTkVEIE1FU1NBR0UtLS0tLQ0K
PiBIYXNoOiBTSEExDQo+IA0KPiBEaWQgdGhpcyBldmVyIGdldCBhcHBsaWVkPw0KPiANCg0KWWVz
DQoNCj4gT24gMS8yMS8yMDEzIDE6NTAgUE0sIEFuZHJleSBCb3J6ZW5rb3Ygd3JvdGU6DQo+ID4g
0JIgU3VuLCAyMCBKYW4gMjAxMyAyMjo1ODoyNiArMDEwMCBWbGFkaW1pciAnz4YtY29kZXIvcGhj
b2RlcicNCj4gPiBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4g0L/QuNGI0LXRgjoNCj4g
PiANCj4gPj4gT24gMjEuMTEuMjAxMiAwMzo1OCwgQW5kcmV5IEJvcnplbmtvdiB3cm90ZToNCj4g
Pj4gDQo+ID4+PiArICAgIGlmIChwLT5tc2Rvc3R5cGUgPT0gR1JVQl9QQ19QQVJUSVRJT05fVFlQ
RV9TRlMpDQo+ID4+IA0KPiA+PiBTRlMgaXMgY29uZnVzaW5nIGFzIHRoZSBwYXJ0aXRpb24gaW4g
cXVlc3Rpb24gaXNuJ3QgU0ZTLCBpdCBqdXN0DQo+ID4+IGhhcHBlbnMgdGhhdCBMRE0gYW5kIFNG
UyBpZHMgY29sbGlkZS4gQWxzbyBhbm90aGVyIHByb2JsZW0gaXMNCj4gPj4gdGhhdCBvZiBib290
aW5nIGluIGNhc2Ugb2YgY29ycnVwdGVkIG1zZG9zIHRhYmxlIGlmIExETSBpcyBpbnRhY3QNCj4g
Pj4gYnV0IGdpdmVuIHRoYXQgdGhlIGtlcm5lbHMgd29uJ3QgYmUgYWJsZSB0byByZWNvZ25pemUg
c3VjaCBhIGNhc2UNCj4gPj4gYW55d2F5IGl0J3MgYSBtaW5vciBvbmUuIENvdWxkIHlvdSB1cGRh
dGUgdGhlIHBhdGNoIG5vdCB0byANCj4gPj4gbWVudGlvbiBTRlM/DQo+ID4+IA0KPiA+IA0KPiA+
IERvbmUuIEFsc28gdXBkYXRlZCBmb3IgbmV3IGhvb2sgQVBJLg0KPiA+IA0KPiA+IA0KPiA+IEZy
b206IEFuZHJleSBCb3J6ZW5rb3YgPGFydmlkamFhckBnbWFpbC5jb20+IFN1YmplY3Q6IFtQQVRD
SF0gY2hlY2sNCj4gPiBmb3IgTERNIHBhcnRpdGlvbiBiZWZvcmUgY2hlY2tpbmcgTERNIGxhYmVs
DQo+ID4gDQo+ID4gVGhlcmUgYXJlIHNldmVyYWwgcmVwb3J0cyBvZiBsZWZ0b3ZlciBMRE0gbGFi
ZWwgYXQgdGhlIGVuZCBvZiBkaXNrIA0KPiA+IGJsb2NraW5nIGluc3RhbGxhdGlvbiBvZiBncnVi
LiBDaGVjayBmb3IgZXhpc3RlbmNlIG9mIExETQ0KPiA+IHBhcnRpdGlvbiBiZWZvcmUgY2hlY2tp
bmcgZm9yIExETSBsYWJlbCB2YWxpZGl0eS4gVGhpcyBpcyB0aGUgc2FtZQ0KPiA+IGNoZWNrIGFz
IGRvbmUgYnkgTGludXgga2VybmVsLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEFuZHJleSBC
b3J6ZW5rb3YgPGFydmlkamFhckBnbWFpbC5jb20+DQo+ID4gDQo+ID4gLS0tIENoYW5nZUxvZyAg
ICAgICAgICAgICAgICAgICAgICB8ICAgIDcgKysrKysrKyBNYWtlZmlsZS51dGlsLmRlZg0KPiA+
IHwgICAgMiArLSBncnViLWNvcmUvZGlzay9sZG0uYyAgICAgICAgICAgfCAgIDQyDQo+ID4gKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLSANCj4gPiBpbmNsdWRlL2dydWIv
bXNkb3NfcGFydGl0aW9uLmggfCAgICAxICsgNCBmaWxlcyBjaGFuZ2VkLCA0OQ0KPiA+IGluc2Vy
dGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL0NoYW5nZUxv
ZyBiL0NoYW5nZUxvZyBpbmRleCAzMmI4OTFhLi5kY2NkY2MxIDEwMDY0NCANCj4gPiAtLS0gYS9D
aGFuZ2VMb2cgKysrIGIvQ2hhbmdlTG9nIEBAIC0xLDMgKzEsMTAgQEAgKzIwMTMtMDEtMjENCj4g
PiBBbmRyZXkgQm9yemVua292IDxhcnZpZGphYXJAZ21haWwuY29tPiArICsJKiBNYWtlZmlsZS51
dGlsLmRlZjogYWRkDQo+ID4gcGFydG1hcC9tc2Rvcy5jIHRvIGNvbW1vbiBsaWJyYXJ5ICsJKg0K
PiA+IGluY2x1ZGUvZ3J1Yi9tc2Rvc19wYXJ0aXRpb24uaDogYWRkIEdSVUJfUENfUEFSVElUSU9O
X1RZUEVfTERNICsJKg0KPiA+IGdydWItY29yZS9kaXNrL2xkbS5jOiBjaGVjayBmb3IgZXhpc3Rl
bmNlIG9mICsNCj4gPiBHUlVCX1BDX1BBUlRJVElPTl9UWVBFX0xETQ0KPiANCj4gLS0tLS1CRUdJ
TiBQR1AgU0lHTkFUVVJFLS0tLS0NCj4gVmVyc2lvbjogR251UEcgdjIuMC4xNyAoTWluZ1czMikN
Cj4gQ29tbWVudDogVXNpbmcgR251UEcgd2l0aCBUaHVuZGVyYmlyZCAtIGh0dHA6Ly93d3cuZW5p
Z21haWwubmV0Lw0KPiANCj4gaVFFY0JBRUJBZ0FHQlFKUnBNQi9BQW9KRUpyQk9sVDZudTc1UWZR
SCtnSTdpUG93cGNCOVViUFdIVDJhT1drYg0KPiAzbWpkS2xCa1pWSmJaT20yam4xa01CaU51dHhj
VmxOaXVFNFhUMm9pYUNXaFdJMnE2eXFCYmtYWEhVcUUrdWlmDQo+IGh1U1B4bS9jemg4bVZ6N0ZO
U3htb3M4cEpqc1hGUTd0WDFqSTZCeW9EcUxqd1R2blhYWWZ4Z1k2TDV0L0JvMVANCj4gK3RGcmRV
QkMwckF3RnE5OXRLWGtRUTgwMlliSitlaUxNZWhuMENRdTJHZ2dWc3ZuWEdaa1diNHRyWXI5OXlT
dw0KPiAvZUZRalc4bUNWYXJiVjFZSDNNcExHL0pkZXZzMHdhcjBWbUI1QnJzeFExcEFSaU1JNWFM
aERFTkdHVEp3YzZYDQo+IHVjU0pZcGxIZEJSalNDcjR1a2RRTk96cjNzLzV3UHdLOVpEYWVPWWtW
RENsbkRLNTRmTThRQnlhK3k2WktBZz0NCj4gPXJLeTINCj4gLS0tLS1FTkQgUEdQIFNJR05BVFVS
RS0tLS0tDQoNCi0tLS0tQkVHSU4gUEdQIFNJR05BVFVSRS0tLS0tDQpWZXJzaW9uOiBHbnVQRyB2
Mi4wLjE5IChHTlUvTGludXgpDQoNCmlFWUVBUkVDQUFZRkFsR2t4NmNBQ2drUVI2TE11dHBkOTR5
cnhRQ2d3bGNTTWd3cWxubzhteXdKM2ZqWDBSdlUNCkFjVUFuMnJlZEhzazN5L3FseTFVemxYdjht
UlF1WlJpDQo9bmxFRg0KLS0tLS1FTkQgUEdQIFNJR05BVFVSRS0tLS0tDQo=

