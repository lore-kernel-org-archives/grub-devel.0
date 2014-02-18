Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WFsM6-0005oc-6V
	for mharc-grub-devel@gnu.org; Tue, 18 Feb 2014 16:37:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1WFsLy-0005oK-8f
	for grub-devel@gnu.org; Tue, 18 Feb 2014 16:37:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1WFsLr-0003g2-CV
	for grub-devel@gnu.org; Tue, 18 Feb 2014 16:37:22 -0500
Received: from e35.co.us.ibm.com ([32.97.110.153]:38115)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tbberry@us.ibm.com>) id 1WFsLr-0003dD-3x
	for grub-devel@gnu.org; Tue, 18 Feb 2014 16:37:15 -0500
Received: from /spool/local
	by e35.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <tbberry@us.ibm.com>;
	Tue, 18 Feb 2014 14:37:12 -0700
Received: from d03dlp01.boulder.ibm.com (9.17.202.177)
	by e35.co.us.ibm.com (192.168.1.135) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 18 Feb 2014 14:37:09 -0700
Received: from b03cxnp07028.gho.boulder.ibm.com
	(b03cxnp07028.gho.boulder.ibm.com [9.17.130.15])
	by d03dlp01.boulder.ibm.com (Postfix) with ESMTP id 47A3A1FF003F
	for <grub-devel@gnu.org>; Tue, 18 Feb 2014 14:37:09 -0700 (MST)
Received: from d03av05.boulder.ibm.com (d03av05.boulder.ibm.com [9.17.195.85])
	by b03cxnp07028.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s1ILadoK8913230
	for <grub-devel@gnu.org>; Tue, 18 Feb 2014 22:36:39 +0100
Received: from d03av05.boulder.ibm.com (localhost [127.0.0.1])
	by d03av05.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP
	id s1ILb9BR008926
	for <grub-devel@gnu.org>; Tue, 18 Feb 2014 14:37:09 -0700
Received: from d03nm112.boulder.ibm.com (d03nm112.boulder.ibm.com [9.63.33.70])
	by d03av05.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s1ILb995008923; Tue, 18 Feb 2014 14:37:09 -0700
In-Reply-To: <20140113125207.GA9599@riva.ucam.org>
References: <OF558EC96A.626A4FF8-ON87257C5C.00610894-86257C5C.0062CA1C@us.ibm.com>
	<20140110235252.2e009052@opensuse.site>
	<20140113125207.GA9599@riva.ucam.org>
To: Colin Watson <cjwatson@ubuntu.com>
MIME-Version: 1.0
Subject: Re: [PATCH] Adding Bi-Endian 32-bit and 64-bit Support to the Grub ELF
	Parser
X-KeepSent: 121A9730:BE2E4DF9-87257C83:00768CE0;
 type=4; name=$KeepSent
X-Mailer: Lotus Notes Release 8.5.3 September 15, 2011
Message-ID: <OF121A9730.BE2E4DF9-ON87257C83.00768CE0-86257C83.0076C150@us.ibm.com>
From: Tomohiro B Berry <tbberry@us.ibm.com>
Date: Tue, 18 Feb 2014 15:37:04 -0600
X-MIMETrack: Serialize by Router on D03NM112/03/M/IBM(Release
	9.0.1IF1|November 26, 2013) at 02/18/2014 14:37:06,
	Serialize complete at 02/18/2014 14:37:06
Content-Type: multipart/alternative;
	boundary="=_alternative 0076C14F86257C83_="
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14021821-6688-0000-0000-000006BAB5C1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.110.153
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 18 Feb 2014 21:37:29 -0000

This is a multipart message in MIME format.
--=_alternative 0076C14F86257C83_=
Content-Type: text/plain; charset="KOI8-R"
Content-Transfer-Encoding: base64

SGkgQ29saW4sDQoNCkp1c3Qgd2FudGluZyB0byBjb25maXJtIHdoZXRoZXIgb3Igbm90IHRoaXMg
cGF0Y2ggaGFzIGJlZW4gaW5jbHVkZWQgDQp1cHN0cmVhbSB5ZXQgb3Igbm90PyAgQW5kIGlmIG5v
dCwgd2hhdCB3ZSBuZWVkIHRvIGFkZC9jaGFuZ2UgdG8gZ2V0IGl0IA0KdXBzdHJlYW0/IA0KDQpU
aGFua3MsDQoNClRvbW8NCg0KDQoNCkZyb206ICAgQ29saW4gV2F0c29uIDxjandhdHNvbkB1YnVu
dHUuY29tPg0KVG86ICAgICBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxA
Z251Lm9yZz4sIA0KQ2M6ICAgICBUb21vaGlybyBCIEJlcnJ5L0F1c3Rpbi9JQk1ASUJNVVMNCkRh
dGU6ICAgMDEvMTMvMjAxNCAwNjo1MiBBTQ0KU3ViamVjdDogICAgICAgIFJlOiBbUEFUQ0hdIEFk
ZGluZyBCaS1FbmRpYW4gMzItYml0IGFuZCA2NC1iaXQgU3VwcG9ydCB0byANCnRoZSBHcnViIEVM
RiBQYXJzZXINCg0KDQoNCk9uIEZyaSwgSmFuIDEwLCAyMDE0IGF0IDExOjUyOjUyUE0gKzA0MDAs
IEFuZHJleSBCb3J6ZW5rb3Ygd3JvdGU6DQo+IPcgRnJpLCAxMCBKYW4gMjAxNCAxMTo1ODo1OCAt
MDYwMA0KPiBUb21vaGlybyBCIEJlcnJ5IDx0YmJlcnJ5QHVzLmlibS5jb20+INDJ28XUOg0KPiA+
IFRoaXMgcGF0Y2ggYWRkcyBiaS1lbmRpYW4gc3VwcG9ydCBmb3IgYm90aCAzMi1iaXQgYW5kIDY0
LWJpdCBlbGYgDQpmaWxlcy4gDQo+ID4gDQo+ID4gSXQgY29tcGFyZXMgdGhlIG5hdGl2ZSBlbmRp
YW5uZXNzIHRvIHRoZSBlbmRpYW5uZXNzIG9mIHRoZSBlbGYgZmlsZSwgDQphbmQgDQo+ID4gc3dh
cHMgdGhlIGhlYWRlciBieXRlcyBpZiBuZWNlc3NhcnkuICBUaGlzIHdpbGwgYWxsb3csIGZvciBl
eGFtcGxlLCANCjMyLWJpdCANCj4gPiBCaWcgRW5kaWFuIGdydWIgdG8gbG9hZCBhIDY0LWJpdCBM
aXR0bGUgRW5kaWFuIGtlcm5lbC4gDQo+IA0KPiBJIHdvbmRlciAtIHdoZW4gYmlnIGVuZGlhbiBn
cnViIHdpbGwgcGFzcyBib290IHBhcmFtZXRlcnMgdG8gbGl0dGxlDQo+IGVuZGlhbiBrZXJuZWwg
LSB3b24ndCB0aGVyZSBiZSBlbmRpYW5uZXNzIG1pc21hdGNoPw0KDQpJIHRoaW5rIHRoaXMgaXMg
cHJvYmFibHkgbm90IGEgcHJvYmxlbSBmb3IgdGhlIGNhc2UgYXQgaGFuZCAocG93ZXJwYyksDQpi
ZWNhdXNlIGNvbW1hbmQtbGluZSBhcmd1bWVudHMgYXJlIHBhc3NlZCBieSB3YXkgb2YgYW4gSUVF
RTEyNzUgcHJvcGVydHkNCnJhdGhlciB0aGFuIHVzaW5nIGEgcG9pbnRlciBpbiBhIHN0cnVjdHVy
ZSBhcyB3ZSBkbyBvbiB4ODYuICBBbmQgdGhlDQprZXJuZWwgZXhwZWN0cyB0byBlbnRlciB0aGUg
UFJPTSBpbiAzMi1iaXQgQkUgbW9kZSwgc28gcGFzc2luZyBpdHMNCmFkZHJlc3MgdGhhdCB3YXkg
cm91bmQgc2hvdWxkIGJlIGZpbmUuDQoNCkhvd2V2ZXIsIFRvbW9oaXJvLCBJIHdvbmRlciBpZiB5
b3UgaGF2ZSB0ZXN0ZWQgdGhpcyB3aXRoIGFuIGluaXRyZD8gIEkNCmRvbid0IHNlZSBjb2RlIGlu
IHRoZSBrZXJuZWwgdG8gY29wZSB3aXRoIGEgYnl0ZXN3YXBwZWQgaW5pdHJkIGFkZHJlc3MNCmFu
ZCBzaXplICh0aG91Z2ggSSBjZXJ0YWlubHkgY291bGQgYmUgbWlzc2luZyBzb21ldGhpbmcpLg0K
DQpJZiB0aGF0IHNpZGUgb2YgdGhpbmdzIGlzIGNvbmZpcm1lZCB0byB3b3JrLCB0aGVuIHRoaXMg
bG9va3MgbW9zdGx5IGZpbmUNCnRvIG1lLg0KDQpJIHdvbmRlciBpZiBwZXJoYXBzIHdlIG91Z2h0
IHRvIG9ubHkgZG8gdGhpcyBvbiBhcmNoaXRlY3R1cmVzIHdoZXJlIHdlDQprbm93IHRoYXQgdGhl
IGtlcm5lbCBjYW4gY29wZSB3aXRoIGJlaW5nIGVudGVyZWQgaW4gdGhlIHdyb25nDQplbmRpYW5u
ZXNzPyAgSSBkb24ndCBrbm93IC0gbWF5YmUgd2UgZG9uJ3QgbmVlZCB0byB3b3JyeSBhcyBvbiBv
dGhlcg0KYXJjaGl0ZWN0dXJlcyB0aGUgY2hhbmNlcyBvZiBydW5uaW5nIGFjcm9zcyBhIHdyb25n
LWVuZGlhbiBrZXJuZWwgYXJlDQpwcmV0dHkgaW5maW5pdGVzaW1hbCBhbnl3YXkuDQoNCi0tIA0K
Q29saW4gV2F0c29uICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgW2Nqd2F0
c29uQHVidW50dS5jb21dDQoNCg0KDQo=
--=_alternative 0076C14F86257C83_=
Content-Type: text/html; charset="KOI8-R"
Content-Transfer-Encoding: base64

PGZvbnQgc2l6ZT0yIGZhY2U9InNhbnMtc2VyaWYiPkhpIENvbGluLDwvZm9udD4NCjxicj4NCjxi
cj48Zm9udCBzaXplPTIgZmFjZT0ic2Fucy1zZXJpZiI+SnVzdCB3YW50aW5nIHRvIGNvbmZpcm0g
d2hldGhlciBvciBub3QNCnRoaXMgcGF0Y2ggaGFzIGJlZW4gaW5jbHVkZWQgdXBzdHJlYW0geWV0
IG9yIG5vdD8gJm5ic3A7QW5kIGlmIG5vdCwgd2hhdA0Kd2UgbmVlZCB0byBhZGQvY2hhbmdlIHRv
IGdldCBpdCB1cHN0cmVhbT8gJm5ic3A7PC9mb250Pg0KPGJyPg0KPGJyPjxmb250IHNpemU9MiBm
YWNlPSJzYW5zLXNlcmlmIj5UaGFua3MsPC9mb250Pg0KPGJyPg0KPGJyPjxmb250IHNpemU9MiBm
YWNlPSJzYW5zLXNlcmlmIj5Ub21vPC9mb250Pg0KPGJyPg0KPGJyPg0KPGJyPg0KPGJyPjxmb250
IHNpemU9MSBjb2xvcj0jNWY1ZjVmIGZhY2U9InNhbnMtc2VyaWYiPkZyb206ICZuYnNwOyAmbmJz
cDsgJm5ic3A7DQombmJzcDs8L2ZvbnQ+PGZvbnQgc2l6ZT0xIGZhY2U9InNhbnMtc2VyaWYiPkNv
bGluIFdhdHNvbiAmbHQ7Y2p3YXRzb25AdWJ1bnR1LmNvbSZndDs8L2ZvbnQ+DQo8YnI+PGZvbnQg
c2l6ZT0xIGNvbG9yPSM1ZjVmNWYgZmFjZT0ic2Fucy1zZXJpZiI+VG86ICZuYnNwOyAmbmJzcDsg
Jm5ic3A7DQombmJzcDs8L2ZvbnQ+PGZvbnQgc2l6ZT0xIGZhY2U9InNhbnMtc2VyaWYiPlRoZSBk
ZXZlbG9wbWVudCBvZg0KR05VIEdSVUIgJmx0O2dydWItZGV2ZWxAZ251Lm9yZyZndDssIDwvZm9u
dD4NCjxicj48Zm9udCBzaXplPTEgY29sb3I9IzVmNWY1ZiBmYWNlPSJzYW5zLXNlcmlmIj5DYzog
Jm5ic3A7ICZuYnNwOyAmbmJzcDsNCiZuYnNwOzwvZm9udD48Zm9udCBzaXplPTEgZmFjZT0ic2Fu
cy1zZXJpZiI+VG9tb2hpcm8gQiBCZXJyeS9BdXN0aW4vSUJNQElCTVVTPC9mb250Pg0KPGJyPjxm
b250IHNpemU9MSBjb2xvcj0jNWY1ZjVmIGZhY2U9InNhbnMtc2VyaWYiPkRhdGU6ICZuYnNwOyAm
bmJzcDsgJm5ic3A7DQombmJzcDs8L2ZvbnQ+PGZvbnQgc2l6ZT0xIGZhY2U9InNhbnMtc2VyaWYi
PjAxLzEzLzIwMTQgMDY6NTIgQU08L2ZvbnQ+DQo8YnI+PGZvbnQgc2l6ZT0xIGNvbG9yPSM1ZjVm
NWYgZmFjZT0ic2Fucy1zZXJpZiI+U3ViamVjdDogJm5ic3A7ICZuYnNwOw0KJm5ic3A7ICZuYnNw
OzwvZm9udD48Zm9udCBzaXplPTEgZmFjZT0ic2Fucy1zZXJpZiI+UmU6IFtQQVRDSF0NCkFkZGlu
ZyBCaS1FbmRpYW4gMzItYml0IGFuZCA2NC1iaXQgU3VwcG9ydCB0byB0aGUgR3J1YiBFTEYgUGFy
c2VyPC9mb250Pg0KPGJyPg0KPGhyIG5vc2hhZGU+DQo8YnI+DQo8YnI+DQo8YnI+PHR0Pjxmb250
IHNpemU9Mj5PbiBGcmksIEphbiAxMCwgMjAxNCBhdCAxMTo1Mjo1MlBNICswNDAwLCBBbmRyZXkg
Qm9yemVua292DQp3cm90ZTo8YnI+DQomZ3Q7IPcgRnJpLCAxMCBKYW4gMjAxNCAxMTo1ODo1OCAt
MDYwMDxicj4NCiZndDsgVG9tb2hpcm8gQiBCZXJyeSAmbHQ7dGJiZXJyeUB1cy5pYm0uY29tJmd0
OyDQydvF1Do8YnI+DQomZ3Q7ICZndDsgVGhpcyBwYXRjaCBhZGRzIGJpLWVuZGlhbiBzdXBwb3J0
IGZvciBib3RoIDMyLWJpdCBhbmQgNjQtYml0DQplbGYgZmlsZXMuIDxicj4NCiZndDsgJmd0OyA8
YnI+DQomZ3Q7ICZndDsgSXQgY29tcGFyZXMgdGhlIG5hdGl2ZSBlbmRpYW5uZXNzIHRvIHRoZSBl
bmRpYW5uZXNzIG9mIHRoZSBlbGYNCmZpbGUsIGFuZCA8YnI+DQomZ3Q7ICZndDsgc3dhcHMgdGhl
IGhlYWRlciBieXRlcyBpZiBuZWNlc3NhcnkuICZuYnNwO1RoaXMgd2lsbCBhbGxvdywgZm9yDQpl
eGFtcGxlLCAzMi1iaXQgPGJyPg0KJmd0OyAmZ3Q7IEJpZyBFbmRpYW4gZ3J1YiB0byBsb2FkIGEg
NjQtYml0IExpdHRsZSBFbmRpYW4ga2VybmVsLiA8YnI+DQomZ3Q7IDxicj4NCiZndDsgSSB3b25k
ZXIgLSB3aGVuIGJpZyBlbmRpYW4gZ3J1YiB3aWxsIHBhc3MgYm9vdCBwYXJhbWV0ZXJzIHRvIGxp
dHRsZTxicj4NCiZndDsgZW5kaWFuIGtlcm5lbCAtIHdvbid0IHRoZXJlIGJlIGVuZGlhbm5lc3Mg
bWlzbWF0Y2g/PGJyPg0KPGJyPg0KSSB0aGluayB0aGlzIGlzIHByb2JhYmx5IG5vdCBhIHByb2Js
ZW0gZm9yIHRoZSBjYXNlIGF0IGhhbmQgKHBvd2VycGMpLDxicj4NCmJlY2F1c2UgY29tbWFuZC1s
aW5lIGFyZ3VtZW50cyBhcmUgcGFzc2VkIGJ5IHdheSBvZiBhbiBJRUVFMTI3NSBwcm9wZXJ0eTxi
cj4NCnJhdGhlciB0aGFuIHVzaW5nIGEgcG9pbnRlciBpbiBhIHN0cnVjdHVyZSBhcyB3ZSBkbyBv
biB4ODYuICZuYnNwO0FuZCB0aGU8YnI+DQprZXJuZWwgZXhwZWN0cyB0byBlbnRlciB0aGUgUFJP
TSBpbiAzMi1iaXQgQkUgbW9kZSwgc28gcGFzc2luZyBpdHM8YnI+DQphZGRyZXNzIHRoYXQgd2F5
IHJvdW5kIHNob3VsZCBiZSBmaW5lLjxicj4NCjxicj4NCkhvd2V2ZXIsIFRvbW9oaXJvLCBJIHdv
bmRlciBpZiB5b3UgaGF2ZSB0ZXN0ZWQgdGhpcyB3aXRoIGFuIGluaXRyZD8gJm5ic3A7STxicj4N
CmRvbid0IHNlZSBjb2RlIGluIHRoZSBrZXJuZWwgdG8gY29wZSB3aXRoIGEgYnl0ZXN3YXBwZWQg
aW5pdHJkIGFkZHJlc3M8YnI+DQphbmQgc2l6ZSAodGhvdWdoIEkgY2VydGFpbmx5IGNvdWxkIGJl
IG1pc3Npbmcgc29tZXRoaW5nKS48YnI+DQo8YnI+DQpJZiB0aGF0IHNpZGUgb2YgdGhpbmdzIGlz
IGNvbmZpcm1lZCB0byB3b3JrLCB0aGVuIHRoaXMgbG9va3MgbW9zdGx5IGZpbmU8YnI+DQp0byBt
ZS48YnI+DQo8YnI+DQpJIHdvbmRlciBpZiBwZXJoYXBzIHdlIG91Z2h0IHRvIG9ubHkgZG8gdGhp
cyBvbiBhcmNoaXRlY3R1cmVzIHdoZXJlIHdlPGJyPg0Ka25vdyB0aGF0IHRoZSBrZXJuZWwgY2Fu
IGNvcGUgd2l0aCBiZWluZyBlbnRlcmVkIGluIHRoZSB3cm9uZzxicj4NCmVuZGlhbm5lc3M/ICZu
YnNwO0kgZG9uJ3Qga25vdyAtIG1heWJlIHdlIGRvbid0IG5lZWQgdG8gd29ycnkgYXMgb24gb3Ro
ZXI8YnI+DQphcmNoaXRlY3R1cmVzIHRoZSBjaGFuY2VzIG9mIHJ1bm5pbmcgYWNyb3NzIGEgd3Jv
bmctZW5kaWFuIGtlcm5lbCBhcmU8YnI+DQpwcmV0dHkgaW5maW5pdGVzaW1hbCBhbnl3YXkuPGJy
Pg0KPGJyPg0KLS0gPGJyPg0KQ29saW4gV2F0c29uICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNw
OyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7DQombmJzcDsgJm5ic3A7ICZuYnNw
OyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwOyAmbmJzcDsgW2Nqd2F0
c29uQHVidW50dS5jb21dPGJyPg0KPGJyPg0KPC9mb250PjwvdHQ+DQo8YnI+DQo=
--=_alternative 0076C14F86257C83_=--


