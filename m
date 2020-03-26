Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHJXZ-0007WE-QP
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 23:50:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33961)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jHJXV-0007W6-TO
 for grub-devel@gnu.org; Wed, 25 Mar 2020 23:50:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jHJXT-0008R4-L1
 for grub-devel@gnu.org; Wed, 25 Mar 2020 23:50:41 -0400
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432]:42070)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jHJXT-0008Q3-Cu
 for grub-devel@gnu.org; Wed, 25 Mar 2020 23:50:39 -0400
Received: by mail-pf1-x432.google.com with SMTP id 22so2113804pfa.9
 for <grub-devel@gnu.org>; Wed, 25 Mar 2020 20:50:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:to:cc:from:subject:message-id:date:user-agent:mime-version
 :content-language:content-transfer-encoding;
 bh=2Kz3SDb7xuGgHgAajF2+KtzrBUYEBP6H6MVFv74SXZw=;
 b=ll8CFuvhmTj58033qXjCe3ViUdJmegjLivR6S+LLhjDymyzvV6AyV/+K1hAtZJsU8f
 CTVojT/YluWsfuTNKN78RL19emekeStQzPpYhRB+438f304S3l1oOkftOEPwaupPwFCY
 q8J/ifYh3Epg+yM1PVDRbYCCNh7rEW/raFBLCQV99yI/QcDe+uoY1yzlPqZs/02UezXt
 iPg0qU5ItfKWGNhdG4X7KtyqBJxZalvNIg5JULIpjBYMtCIuq1iMPcVI1QL6ch4uBMVH
 1g+G/eh9G13Lz/zqgpiyLckckj5Np2Wie23gugsaqL2X1o42A1gF2gYEu3Tz2rFCsWXx
 10wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:to:cc:from:subject:message-id:date
 :user-agent:mime-version:content-language:content-transfer-encoding;
 bh=2Kz3SDb7xuGgHgAajF2+KtzrBUYEBP6H6MVFv74SXZw=;
 b=BhaAk40E4NTXNsHXHSToQa9f2pAi5NWizWbcqWeRnDHgFlKrI6VRK+4TO81EZXHpp8
 Lh9TrHEaa06Qkzkde2KqaQKnGNFwAZ6qoakNZ5Bt9RX/SodY/cuBZ00laV46bfqYWy4n
 2M6SJ9iVOtm7JRYBn6WE9aJ9pk0eN/nELAn4Y4wG1af+8o5wYaBhAUb1RHcOLJYdjHWp
 jYZRs8XiEwAie+w+TftOTjNsXqbWK+mb81y4wtEx/ax49KgYzNU+iIi5UEr/ziUAImAW
 iVRLFyNoCGy7V06tGcwFg8jvPhylTqvQFWSOlKnbDfbrcusuATWIBJ39olCRmuKOVBWu
 TRvw==
X-Gm-Message-State: ANhLgQ09s7Tkb7WYUx2OC/gh8mJSvZFAqdyaGw5yMNnvRnnvptGCm5El
 oyH1/jgvM3ulXrna2pDnaJY=
X-Google-Smtp-Source: ADFU+vvbZxmeP5RMuzrHMLX+8DeiLCO3ybRB/M5yNEOWzheMDfYseo9fiE6lVZDZ0eOWBK23FM/Bnw==
X-Received: by 2002:a62:834c:: with SMTP id h73mr6938207pfe.59.1585194637930; 
 Wed, 25 Mar 2020 20:50:37 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id k1sm495760pgg.56.2020.03.25.20.50.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 25 Mar 2020 20:50:37 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
To: grub-devel@gnu.org
Cc: mchang@suse.com
From: PGNet Dev <pgnet.dev@gmail.com>
Subject: =?UTF-8?B?ZnMvbnRmc2NvbXAuYzo4MjoxMTogZXJyb3I6IOKAmGZsZ+KAmSBtYXkg?=
 =?UTF-8?Q?be_used_uninitialized_in_this_function_=5b-Werror=3dmaybe-uniniti?=
 =?UTF-8?Q?alized=5d?=
Message-ID: <bb19a213-63ee-3eb8-463c-3721f01f981d@gmail.com>
Date: Wed, 25 Mar 2020 20:50:36 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::432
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
X-List-Received-Date: Thu, 26 Mar 2020 03:50:44 -0000

YnVpbGRpbmcNCg0KCWNkIGdydWINCglnaXQgbG9nIHwgaGVhZCAtbjUNCgkJY29tbWl0IDU1
MmM5ZmQwODEyMmEzMDM2YzcyNGNlOTZkZmU2OGFhMmY3NTcwNWYNCgkJQXV0aG9yOiBQYXRy
aWNrIFN0ZWluaGFyZHQgPHBzQHBrcy5pbT4NCgkJRGF0ZTogICBTYXQgTWFyIDcgMTc6Mjk6
MDkgMjAyMCArMDEwMA0KDQoJCSAgICBnbnVsaWI6IEZpeCBidWlsZCBvZiBiYXNlNjQgd2hl
biBjb21waWxpbmcgd2l0aCBtZW1vcnkgZGVidWdnaW5nDQoNCndpdGgNCg0KCWdjYyAtLXZl
cnNpb24NCgkJZ2NjIChTVVNFIExpbnV4KSAxMC4wLjEgMjAyMDAzMjQgKGV4cGVyaW1lbnRh
bCkgW3JldmlzaW9uIDc1YzI0YTA4ZDY5N2Q2NDQyZmU2YzI2MTQyZjA1NTlmODAzYWY5Nzdd
DQoNCnBhdGNoZWQNCg0KCXBhdGNoIC1wMSA8IC90bXAvZ3J1Yl9wYXRjaGVzL2dydWJfcGF0
Y2hlcy8wMDAxLW1kcmFpZDF4X2xpbnV4LUZpeC1nY2MxMC1lcnJvci1XZXJyb3ItYXJyYXkt
Ym91bmRzLnBhdGNoDQoJCXBhdGNoaW5nIGZpbGUgZ3J1Yi1jb3JlL2Rpc2svbWRyYWlkMXhf
bGludXguYw0KCXBhdGNoIC1wMSA8IC90bXAvZ3J1Yl9wYXRjaGVzL2dydWJfcGF0Y2hlcy8w
MDAyLXpmcy1GaXgtZ2NjMTAtZXJyb3ItV2Vycm9yLXplcm8tbGVuZ3RoLWJvdW5kcy5wYXRj
aA0KCQlwYXRjaGluZyBmaWxlIGdydWItY29yZS9mcy96ZnMvemZzLmMNCgkJcGF0Y2hpbmcg
ZmlsZSBpbmNsdWRlL2dydWIvemZzL3phcF9sZWFmLmgNCg0KZnJvbQ0KDQoJaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjAtMDMvbXNnMDAyMjIu
aHRtbA0KDQpjb25maWcncyBvaw0KDQoJdW5zZXQgQ0MgQ1BQDQoJLi9ib290c3RyYXANCgku
L2F1dG9nZW4uc2gNCgkuL2NvbmZpZ3VyZQ0KDQpidWlsZCBGQUlMcw0KDQoJbWFrZSBWPTEN
Cg0KCQlnY2MgLURIQVZFX0NPTkZJR19IIC1JLiAgLVdhbGwgLVcgLURHUlVCX1VUSUw9MSAt
RF9GSUxFX09GRlNFVF9CSVRTPTY0IC1JLi9pbmNsdWRlIC1ER1JVQl9GSUxFPVwiZ3J1Yi1j
b3JlL2ZzL250ZnNjb21wLmNcIiAtSS4gLUkuIC1JLiAtSS4gLUkuL2luY2x1ZGUgLUkuL2lu
Y2x1ZGUgLUkuL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjLyAgLUkuL2dydWIt
Y29yZS9saWIvbWluaWx6byAtSS4vZ3J1Yi1jb3JlL2xpYi94emVtYmVkIC1JLi9ncnViLWNv
cmUvbGliL3pzdGQgLURNSU5JTFpPX0hBVkVfQ09ORklHX0ggLU8zIC1XYWxsIC1mc3RhY2st
cHJvdGVjdG9yLXN0cm9uZyAtZnVud2luZC10YWJsZXMgLWZhc3luY2hyb25vdXMtdW53aW5k
LXRhYmxlcyAtZm1lc3NhZ2UtbGVuZ3RoPTAgLWdyZWNvcmQtZ2NjLXN3aXRjaGVzIC1tYXJj
aD1uYXRpdmUgLW10dW5lPW5hdGl2ZSAtRF9GT1JUSUZZX1NPVVJDRT0yIC1EX0ZJTEVfT0ZG
U0VUX0JJVFM9NjQgLVdhbGwgLVcgLVdzaGFkb3cgLVdwb2ludGVyLWFyaXRoIC1XdW5kZWYg
LVdjaGFyLXN1YnNjcmlwdHMgLVdjb21tZW50IC1XZGVwcmVjYXRlZC1kZWNsYXJhdGlvbnMg
LVdkaXNhYmxlZC1vcHRpbWl6YXRpb24gLVdkaXYtYnktemVybyAtV2Zsb2F0LWVxdWFsIC1X
Zm9ybWF0LWV4dHJhLWFyZ3MgLVdmb3JtYXQtc2VjdXJpdHkgLVdmb3JtYXQteTJrIC1XaW1w
bGljaXQgLVdpbXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbiAtV2ltcGxpY2l0LWludCAt
V21haW4gLVdtaXNzaW5nLWJyYWNlcyAtV21pc3NpbmctZm9ybWF0LWF0dHJpYnV0ZSAtV211
bHRpY2hhciAtV3BhcmVudGhlc2VzIC1XcmV0dXJuLXR5cGUgLVdzZXF1ZW5jZS1wb2ludCAt
V3NoYWRvdyAtV3NpZ24tY29tcGFyZSAtV3N3aXRjaCAtV3RyaWdyYXBocyAtV3Vua25vd24t
cHJhZ21hcyAtV3VudXNlZCAtV3VudXNlZC1mdW5jdGlvbiAtV3VudXNlZC1sYWJlbCAtV3Vu
dXNlZC1wYXJhbWV0ZXIgLVd1bnVzZWQtdmFsdWUgIC1XdW51c2VkLXZhcmlhYmxlIC1Xd3Jp
dGUtc3RyaW5ncyAtV25lc3RlZC1leHRlcm5zIC1Xc3RyaWN0LXByb3RvdHlwZXMgLVdjYXN0
LWFsaWduICAtV2V4dHJhIC1XYXR0cmlidXRlcyAtV2VuZGlmLWxhYmVscyAtV2luaXQtc2Vs
ZiAtV2ludC10by1wb2ludGVyLWNhc3QgLVdpbnZhbGlkLXBjaCAtV21pc3NpbmctZmllbGQt
aW5pdGlhbGl6ZXJzIC1Xbm9ubnVsbCAtV292ZXJmbG93IC1XdmxhIC1XcG9pbnRlci10by1p
bnQtY2FzdCAtV3N0cmljdC1hbGlhc2luZyAtV3ZhcmlhZGljLW1hY3JvcyAtV3ZvbGF0aWxl
LXJlZ2lzdGVyLXZhciAtV3BvaW50ZXItc2lnbiAtV21pc3NpbmctaW5jbHVkZS1kaXJzIC1X
bWlzc2luZy1wcm90b3R5cGVzIC1XbWlzc2luZy1kZWNsYXJhdGlvbnMgLVdmb3JtYXQ9MiAt
V2Vycm9yICAtZm5vLWJ1aWx0aW4gLVduby11bmRlZiAtTzMgLVdhbGwgLWZzdGFjay1wcm90
ZWN0b3Itc3Ryb25nIC1mdW53aW5kLXRhYmxlcyAtZmFzeW5jaHJvbm91cy11bndpbmQtdGFi
bGVzIC1mbWVzc2FnZS1sZW5ndGg9MCAtZ3JlY29yZC1nY2Mtc3dpdGNoZXMgLW1hcmNoPW5h
dGl2ZSAtbXR1bmU9bmF0aXZlIC1NVCBncnViLWNvcmUvZnMvbGliZ3J1Ym1vZHNfYS1udGZz
Y29tcC5vIC1NRCAtTVAgLU1GIGdydWItY29yZS9mcy8uZGVwcy11dGlsL2xpYmdydWJtb2Rz
X2EtbnRmc2NvbXAuVHBvIC1jIC1vIGdydWItY29yZS9mcy9saWJncnVibW9kc19hLW50ZnNj
b21wLm8gYHRlc3QgLWYgJ2dydWItY29yZS9mcy9udGZzY29tcC5jJyB8fCBlY2hvICcuLydg
Z3J1Yi1jb3JlL2ZzL250ZnNjb21wLmMNCgkJZ3J1Yi1jb3JlL2ZzL250ZnNjb21wLmM6IElu
IGZ1bmN0aW9uIOKAmHJlYWRfYmxvY2vigJk6DQoJCWdydWItY29yZS9mcy9udGZzY29tcC5j
OjgyOjExOiBlcnJvcjog4oCYZmxn4oCZIG1heSBiZSB1c2VkIHVuaW5pdGlhbGl6ZWQgaW4g
dGhpcyBmdW5jdGlvbiBbLVdlcnJvcj1tYXliZS11bmluaXRpYWxpemVkXQ0KCQkgICA4MiB8
ICAgICAgIGlmIChmbGcgJiAweDgwMDApDQoJCSAgICAgIHwgICAgICAgICAgIF5+fg0KCQln
cnViLWNvcmUvZnMvbnRmc2NvbXAuYzo3NDoxNzogbm90ZTog4oCYZmxn4oCZIHdhcyBkZWNs
YXJlZCBoZXJlDQoJCSAgIDc0IHwgICBncnViX3VpbnQxNl90IGZsZywgY250Ow0KCQkgICAg
ICB8ICAgICAgICAgICAgICAgICBefn4NCgkJY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJl
YXRlZCBhcyBlcnJvcnMNCgkJbWFrZVsyXTogKioqIFtNYWtlZmlsZTo3NjQ3OiBncnViLWNv
cmUvZnMvbGliZ3J1Ym1vZHNfYS1udGZzY29tcC5vXSBFcnJvciAxDQoJCW1ha2VbMl06IExl
YXZpbmcgZGlyZWN0b3J5ICcvdXNyL2xvY2FsL3NyYy9ncnViJw0KCQltYWtlWzFdOiAqKiog
W01ha2VmaWxlOjExOTIwOiBhbGwtcmVjdXJzaXZlXSBFcnJvciAxDQoJCW1ha2VbMV06IExl
YXZpbmcgZGlyZWN0b3J5ICcvdXNyL2xvY2FsL3NyYy9ncnViJw0KCQltYWtlOiAqKiogW01h
a2VmaWxlOjM3NzI6IGFsbF0gRXJyb3IgMg0K

