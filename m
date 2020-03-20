Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jFCwx-0003DW-OD
	for mharc-grub-devel@gnu.org; Fri, 20 Mar 2020 04:24:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44333)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jFCwv-0003BU-OC
 for grub-devel@gnu.org; Fri, 20 Mar 2020 04:24:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jFCwu-0001Rz-GO
 for grub-devel@gnu.org; Fri, 20 Mar 2020 04:24:13 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:56579 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jFCwu-0001Cq-7C
 for grub-devel@gnu.org; Fri, 20 Mar 2020 04:24:12 -0400
Received: from [192.168.1.6] (x4d0bb118.dyn.telefonica.de [77.11.177.24])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id D829320643C67
 for <grub-devel@gnu.org>; Fri, 20 Mar 2020 09:24:00 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: =?UTF-8?Q?disk/mdraid1x=5flinux=2ec=3a181=3a15=3a_warning=3a_array_?=
 =?UTF-8?Q?subscript_=3cunknown=3e_is_outside_array_bounds_of_=e2=80=98grub?=
 =?UTF-8?B?X3VpbnQxNl90WzBd4oCZIHtha2Eg4oCYc2hvcnQgdW5zaWduZWQgaW50WzBd4oCZ?=
 =?UTF-8?Q?=7d_=5b-Warray-bounds=5d?=
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <fda623d3-634d-dbc2-74e6-387bd7040a00@molgen.mpg.de>
Date: Fri, 20 Mar 2020 09:24:00 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Mar 2020 08:24:15 -0000

RGVhciBHUlVCIGZvbGtzLA0KDQoNClVzaW5nIERlYmlhbiBTaWQvdW5zdGFibGUgd2l0aA0K
DQogICAgIGdjYyAoRGViaWFuIDEwLTIwMjAwMzEyLTIpIDEwLjAuMSAyMDIwMDMxMiAoZXhw
ZXJpbWVudGFsKSBbbWFzdGVyIA0KcmV2aXNpb24gYzU2ODcxZGQxNWE6N2JhNmU3ZjBmMjE6
ZGFmMjg1MmI4ODM3NjJkOTIxMzYxNDYyZGFkMWY5OTMyMGZhY2EyYV0NCg0KYnVpbGRpbmcg
R1JVQiBmYWlscyB3aXRoIHRoZSBlcnJvciBiZWxvdyBkdWUgdG8gdHJlYXRpbmcgd2Fybmlu
Z3MgYXMgZXJyb3JzLg0KDQo+IGdjYyAtREhBVkVfQ09ORklHX0ggLUkuIC1JLi4gIC1XYWxs
IC1XICAtREdSVUJfTUFDSElORV9FRkk9MSAtREdSVUJfTUFDSElORT1YODZfNjRfRUZJIC1t
NjQgLW5vc3RkaW5jIC1pc3lzdGVtIC91c3IvbGliL2djYy94ODZfNjQtbGludXgtZ251LzEw
L2luY2x1ZGUgLUkuLi9pbmNsdWRlIC1JLi4vaW5jbHVkZSAtREdSVUJfRklMRT1cImRpc2sv
bWRyYWlkMXhfbGludXguY1wiIC1JLiAtSS4gLUkuLiAtSS4uIC1JLi4vaW5jbHVkZSAtSS4u
L2luY2x1ZGUgLUkuLi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3NyYy8gICAgLURf
RklMRV9PRkZTRVRfQklUUz02NCAtT3MgLW02NCAtV2FsbCAtVyAtV3NoYWRvdyAtV3BvaW50
ZXItYXJpdGggLVd1bmRlZiAtV2NoYXItc3Vic2NyaXB0cyAtV2NvbW1lbnQgLVdkZXByZWNh
dGVkLWRlY2xhcmF0aW9ucyAtV2Rpc2FibGVkLW9wdGltaXphdGlvbiAtV2Rpdi1ieS16ZXJv
IC1XZmxvYXQtZXF1YWwgLVdmb3JtYXQtZXh0cmEtYXJncyAtV2Zvcm1hdC1zZWN1cml0eSAt
V2Zvcm1hdC15MmsgLVdpbXBsaWNpdCAtV2ltcGxpY2l0LWZ1bmN0aW9uLWRlY2xhcmF0aW9u
IC1XaW1wbGljaXQtaW50IC1XbWFpbiAtV21pc3NpbmctYnJhY2VzIC1XbWlzc2luZy1mb3Jt
YXQtYXR0cmlidXRlIC1XbXVsdGljaGFyIC1XcGFyZW50aGVzZXMgLVdyZXR1cm4tdHlwZSAt
V3NlcXVlbmNlLXBvaW50IC1Xc2hhZG93IC1Xc2lnbi1jb21wYXJlIC1Xc3dpdGNoIC1XdHJp
Z3JhcGhzIC1XdW5rbm93bi1wcmFnbWFzIC1XdW51c2VkIC1XdW51c2VkLWZ1bmN0aW9uIC1X
dW51c2VkLWxhYmVsIC1XdW51c2VkLXBhcmFtZXRlciAtV3VudXNlZC12YWx1ZSAgLVd1bnVz
ZWQtdmFyaWFibGUgLVd3cml0ZS1zdHJpbmdzIC1XbmVzdGVkLWV4dGVybnMgLVdzdHJpY3Qt
cHJvdG90eXBlcyAtZyAtV3JlZHVuZGFudC1kZWNscyAtV21pc3NpbmctcHJvdG90eXBlcyAt
V21pc3NpbmctZGVjbGFyYXRpb25zICAtV2V4dHJhIC1XYXR0cmlidXRlcyAtV2VuZGlmLWxh
YmVscyAtV2luaXQtc2VsZiAtV2ludC10by1wb2ludGVyLWNhc3QgLVdpbnZhbGlkLXBjaCAt
V21pc3NpbmctZmllbGQtaW5pdGlhbGl6ZXJzIC1Xbm9ubnVsbCAtV292ZXJmbG93IC1Xdmxh
IC1XcG9pbnRlci10by1pbnQtY2FzdCAtV3N0cmljdC1hbGlhc2luZyAtV3ZhcmlhZGljLW1h
Y3JvcyAtV3ZvbGF0aWxlLXJlZ2lzdGVyLXZhciAtV3BvaW50ZXItc2lnbiAtV21pc3Npbmct
aW5jbHVkZS1kaXJzIC1XbWlzc2luZy1wcm90b3R5cGVzIC1XbWlzc2luZy1kZWNsYXJhdGlv
bnMgLVdmb3JtYXQ9MiAtZnJlZy1zdHJ1Y3QtcmV0dXJuIC1tbm8tbW14IC1tbm8tc3NlIC1t
bm8tc3NlMiAtbW5vLXNzZTMgLW1uby0zZG5vdyAtbXNvZnQtZmxvYXQgLWZuby1kd2FyZjIt
Y2ZpLWFzbSAtbW5vLXN0YWNrLWFyZy1wcm9iZSAtZm5vLWFzeW5jaHJvbm91cy11bndpbmQt
dGFibGVzIC1mbm8tdW53aW5kLXRhYmxlcyAtZm5vLWlkZW50IC1tY21vZGVsPWxhcmdlIC1t
bm8tcmVkLXpvbmUgLWZuby1QSUUgLWZuby1waWUgLWZuby1zdGFjay1wcm90ZWN0b3IgLVd0
cmFtcG9saW5lcyAgIC1mZnJlZXN0YW5kaW5nICAgLU1UIGRpc2svbWRyYWlkMXhfbW9kdWxl
LW1kcmFpZDF4X2xpbnV4Lm8gLU1EIC1NUCAtTUYgZGlzay8uZGVwcy1jb3JlL21kcmFpZDF4
X21vZHVsZS1tZHJhaWQxeF9saW51eC5UcG8gLWMgLW8gZGlzay9tZHJhaWQxeF9tb2R1bGUt
bWRyYWlkMXhfbGludXgubyBgdGVzdCAtZiAnZGlzay9tZHJhaWQxeF9saW51eC5jJyB8fCBl
Y2hvICcuLydgZGlzay9tZHJhaWQxeF9saW51eC5jDQo+IGRpc2svbWRyYWlkMXhfbGludXgu
YzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9tZHJhaWRfZGV0ZWN04oCZOg0KPiBkaXNrL21kcmFp
ZDF4X2xpbnV4LmM6MTgxOjE1OiB3YXJuaW5nOiBhcnJheSBzdWJzY3JpcHQgPHVua25vd24+
IGlzIG91dHNpZGUgYXJyYXkgYm91bmRzIG9mIOKAmGdydWJfdWludDE2X3RbMF3igJkge2Fr
YSDigJhzaG9ydCB1bnNpZ25lZCBpbnRbMF3igJl9IFstV2FycmF5LWJvdW5kc10NCj4gICAx
ODEgfCAgICAgIChjaGFyICopICZzYi5kZXZfcm9sZXNbZ3J1Yl9sZV90b19jcHUzMiAoc2Iu
ZGV2X251bWJlcildDQo+ICAgICAgIHwgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+
fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fg0KPiBkaXNrL21kcmFpZDF4X2xpbnV4
LmM6OTg6MTc6IG5vdGU6IHdoaWxlIHJlZmVyZW5jaW5nIOKAmGRldl9yb2xlc+KAmQ0KPiAg
ICA5OCB8ICAgZ3J1Yl91aW50MTZfdCBkZXZfcm9sZXNbXTsgLyogUm9sZSBpbiBhcnJheSwg
b3IgMHhmZmZmIGZvciBhIHNwYXJlLCBvciAweGZmZmUgZm9yIGZhdWx0eS4gICovDQo+ICAg
ICAgIHwgICAgICAgICAgICAgICAgIF5+fn5+fn5+fg0KPiBkaXNrL21kcmFpZDF4X2xpbnV4
LmM6MTI3OjMzOiBub3RlOiBkZWZpbmVkIGhlcmUg4oCYc2LigJkNCj4gICAxMjcgfCAgICAg
ICBzdHJ1Y3QgZ3J1Yl9yYWlkX3N1cGVyXzF4IHNiOw0KPiAgICAgICB8DQoNCkNvZGUgaW4g
cXVlc3Rpb24gc2VlbXMgdG8gYmU6DQoNCiAgICAgICBpZiAoZ3J1Yl9kaXNrX3JlYWQgKGRp
c2ssIHNlY3RvciwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgIChjaGFyICopICZzYi5k
ZXZfcm9sZXNbZ3J1Yl9sZV90b19jcHUzMiANCihzYi5kZXZfbnVtYmVyKV0NCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC0gKGNoYXIgKikgJnNiLA0KICAgICAgICAgICAgICAgICAg
ICAgICAgICAgc2l6ZW9mIChyb2xlKSwgJnJvbGUpKQ0KICAgICAgICAgcmV0dXJuIE5VTEw7
DQoNCk5vcm1hbGx5LCBpdCBzaG91bGQgYmUgZml4ZWQgYnkgdXNpbmcgYGdydWJfdWludDE2
X3RbXWAgaW5zdGVhZCBvZiANCmBncnViX3VpbnQxNl90WzBdYCwgYnV0IEkgaGF2ZW7igJl0
IGZvdW5kIG91dCB3aGVyZSB5ZXQuDQoNCg0KS2luZCByZWdhcmRzLA0KDQpQYXVsDQo=

