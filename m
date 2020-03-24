Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGakB-0007IM-N8
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2020 00:00:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54998)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGak7-0007I5-Me
 for grub-devel@gnu.org; Tue, 24 Mar 2020 00:00:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGak5-0007vo-0n
 for grub-devel@gnu.org; Tue, 24 Mar 2020 00:00:43 -0400
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431]:43649)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jGak4-0007ts-OV
 for grub-devel@gnu.org; Tue, 24 Mar 2020 00:00:40 -0400
Received: by mail-pf1-x431.google.com with SMTP id f206so8625008pfa.10
 for <grub-devel@gnu.org>; Mon, 23 Mar 2020 21:00:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:to:from:subject:message-id:date:user-agent:mime-version
 :content-language:content-transfer-encoding;
 bh=m99f5xLz5lZpgT2yLEq92fGXawUkUI29Lw1SDHc6wRU=;
 b=bq2+DSQpSTx5uy5QbwXkOxj0EOaCMD9dAZfx8Dhq8yPfImHzG0yZJtTGIngL4nYV+c
 8KTQGIblQyukQlDRgwXVHN1iTtFfTfKoZ73h4eWwmu57YKipjvuyLB7tsCnMKuCof+sL
 P5ezLd46uCMFDs5aBJdGWuYTNMyJzOtj44/9LPE+KPl32RJdSOBZgACi2aZW3mlL6mmu
 9YjUgZD1Amj7juN+6JJiMmUmC7RD2woW43BPjI5w908+u51DLyePok5yoQAas6D+RSus
 ZC7kVKcgYJbQMUr4JmfAJScdBilXgFYvxjQzKceo1eK9XOGp39BGlXU3YAAEUK5F6h60
 bw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:to:from:subject:message-id:date
 :user-agent:mime-version:content-language:content-transfer-encoding;
 bh=m99f5xLz5lZpgT2yLEq92fGXawUkUI29Lw1SDHc6wRU=;
 b=dwZMjYU4aaAd0YKD0zNqED9as/hsg7tmKLjtP0KRIn6fd8lgjZv7yhv71waQ7FI8iO
 uyAk/F+lK5EfwBJbBQw1dvQ1nzRdMdz4zdUNIliRitDfcdMMEXAmsa7tL/wX+UHEJLQx
 KAalJ2tAVM389KZEez0hHXzsQJFZhxPBpx4CQ0f/Jr4rbqoNZFAB4hohiRXoIdVd9jfH
 t/2DbZXMCizUigA4p+3HE6ikYKbedrifKBLJiuVvdIJgZq1H+urF3YhhkfUPSJiuAtB5
 vztByEgTqh7Kize3F8ucg+7DHTrdiUY5nn4ryXU4DRprnzr+ewJGBBGS9Na2s4XHQdiI
 bKyw==
X-Gm-Message-State: ANhLgQ0rn5mg3DgbCMl5KUnCh2sV02bnZFYge4qSJcmNXqjT6HdSPqaZ
 Df4PBvlw5BGT/FPcRZBWh2kP1QSj
X-Google-Smtp-Source: ADFU+vviUWuiovnfcRlkHu0gVeaBUQ293bIxCNVOmCqWSI20gSoIHgwSzgdgMEUnK12o1hvafJlsDA==
X-Received: by 2002:a63:89c1:: with SMTP id
 v184mr26517217pgd.333.1585022438721; 
 Mon, 23 Mar 2020 21:00:38 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id w31sm13369817pgl.84.2020.03.23.21.00.38
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 23 Mar 2020 21:00:38 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
To: grub-devel@gnu.org
From: PGNet Dev <pgnet.dev@gmail.com>
Subject: grub/head build with pre-release GCC10 ; fail @
 "grub-core/disk/mdraid1x_linux.c:181:15: error: ..."
Message-ID: <8eb2f510-0ec6-bb91-4833-1ecce54d7701@gmail.com>
Date: Mon, 23 Mar 2020 21:00:37 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::431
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
X-List-Received-Date: Tue, 24 Mar 2020 04:00:46 -0000

wqBidWlsZGluZyBjdXJyZW4gaGVhZCwNCg0KCWdpdCBjbG9uZSBodHRwczovL2dpdC5zYXZh
bm5haC5nbnUub3JnL2dpdC9ncnViLmdpdA0KCWNkIGdydWINCglnaXQgZGVzY3JpYmUNCgkJ
Z3J1Yi0yLjA0LTcxLWc1NTJjOWZkMDgNCg0Kd2l0aCBzb29uKGlzaCktdG8tYmUtcmVsZWFz
ZSBHQ0MxMA0KDQoJZ2NjIC0tdmVyc2lvbg0KCQlnY2MgKFNVU0UgTGludXgpIDEwLjAuMSAy
MDIwMDMyMCAoZXhwZXJpbWVudGFsKSBbcmV2aXNpb24gN2Q0NTQ5YjJjZDIwOWViNjIxNDUz
Y2UxM2JlN2ZmZDg0ZmZhNzIwYV0NCg0KY29uZmlnJ3MgT0sNCg0KCXVuc2V0IENDIENQUA0K
CS4vYm9vdHN0cmFwDQoJLi9hdXRvZ2VuLnNoDQoJLi9jb25maWd1cmUNCg0KYnVpbGQgZmFp
bHMsDQoNCm1ha2UgVj0xDQoJLi4uDQoJZ2NjIC1ESEFWRV9DT05GSUdfSCAtSS4gIC1XYWxs
IC1XIC1ER1JVQl9VVElMPTEgLURfRklMRV9PRkZTRVRfQklUUz02NCAtSS4vaW5jbHVkZSAt
REdSVUJfRklMRT1cImdydWItY29yZS9kaXNrL21kcmFpZDF4X2xpbnV4LmNcIiAtSS4gLUku
IC1JLiAtSS4gLUkuL2luY2x1ZGUgLUkuL2luY2x1ZGUgLUkuL2dydWItY29yZS9saWIvbGli
Z2NyeXB0LWdydWIvc3JjLyAgLUkuL2dydWItY29yZS9saWIvbWluaWx6byAtSS4vZ3J1Yi1j
b3JlL2xpYi94emVtYmVkIC1JLi9ncnViLWNvcmUvbGliL3pzdGQgLURNSU5JTFpPX0hBVkVf
Q09ORklHX0ggLU8zIC1XYWxsIC1mc3RhY2stcHJvdGVjdG9yLXN0cm9uZyAtZnVud2luZC10
YWJsZXMgLWZhc3luY2hyb25vdXMtdW53aW5kLXRhYmxlcyAtZm1lc3NhZ2UtbGVuZ3RoPTAg
LWdyZWNvcmQtZ2NjLXN3aXRjaGVzIC1tYXJjaD1uYXRpdmUgLW10dW5lPW5hdGl2ZSAtRF9G
T1JUSUZZX1NPVVJDRT0yIC1EX0ZJTEVfT0ZGU0VUX0JJVFM9NjQgLVdhbGwgLVcgLVdzaGFk
b3cgLVdwb2ludGVyLWFyaXRoIC1XdW5kZWYgLVdjaGFyLXN1YnNjcmlwdHMgLVdjb21tZW50
IC1XZGVwcmVjYXRlZC1kZWNsYXJhdGlvbnMgLVdkaXNhYmxlZC1vcHRpbWl6YXRpb24gLVdk
aXYtYnktemVybyAtV2Zsb2F0LWVxdWFsIC1XZm9ybWF0LWV4dHJhLWFyZ3MgLVdmb3JtYXQt
c2VjdXJpdHkgLVdmb3JtYXQteTJrIC1XaW1wbGljaXQgLVdpbXBsaWNpdC1mdW5jdGlvbi1k
ZWNsYXJhdGlvbiAtV2ltcGxpY2l0LWludCAtV21haW4gLVdtaXNzaW5nLWJyYWNlcyAtV21p
c3NpbmctZm9ybWF0LWF0dHJpYnV0ZSAtV211bHRpY2hhciAtV3BhcmVudGhlc2VzIC1XcmV0
dXJuLXR5cGUgLVdzZXF1ZW5jZS1wb2ludCAtV3NoYWRvdyAtV3NpZ24tY29tcGFyZSAtV3N3
aXRjaCAtV3RyaWdyYXBocyAtV3Vua25vd24tcHJhZ21hcyAtV3VudXNlZCAtV3VudXNlZC1m
dW5jdGlvbiAtV3VudXNlZC1sYWJlbCAtV3VudXNlZC1wYXJhbWV0ZXIgLVd1bnVzZWQtdmFs
dWUgIC1XdW51c2VkLXZhcmlhYmxlIC1Xd3JpdGUtc3RyaW5ncyAtV25lc3RlZC1leHRlcm5z
IC1Xc3RyaWN0LXByb3RvdHlwZXMgLVdjYXN0LWFsaWduICAtV2V4dHJhIC1XYXR0cmlidXRl
cyAtV2VuZGlmLWxhYmVscyAtV2luaXQtc2VsZiAtV2ludC10by1wb2ludGVyLWNhc3QgLVdp
bnZhbGlkLXBjaCAtV21pc3NpbmctZmllbGQtaW5pdGlhbGl6ZXJzIC1Xbm9ubnVsbCAtV292
ZXJmbG93IC1XdmxhIC1XcG9pbnRlci10by1pbnQtY2FzdCAtV3N0cmljdC1hbGlhc2luZyAt
V3ZhcmlhZGljLW1hY3JvcyAtV3ZvbGF0aWxlLXJlZ2lzdGVyLXZhciAtV3BvaW50ZXItc2ln
biAtV21pc3NpbmctaW5jbHVkZS1kaXJzIC1XbWlzc2luZy1wcm90b3R5cGVzIC1XbWlzc2lu
Zy1kZWNsYXJhdGlvbnMgLVdmb3JtYXQ9MiAtV2Vycm9yICAtZm5vLWJ1aWx0aW4gLVduby11
bmRlZiAtTzMgLVdhbGwgLWZzdGFjay1wcm90ZWN0b3Itc3Ryb25nIC1mdW53aW5kLXRhYmxl
cyAtZmFzeW5jaHJvbm91cy11bndpbmQtdGFibGVzIC1mbWVzc2FnZS1sZW5ndGg9MCAtZ3Jl
Y29yZC1nY2Mtc3dpdGNoZXMgLW1hcmNoPW5hdGl2ZSAtbXR1bmU9bmF0aXZlIC1NVCBncnVi
LWNvcmUvZGlzay9saWJncnVibW9kc19hLW1kcmFpZDF4X2xpbnV4Lm8gLU1EIC1NUCAtTUYg
Z3J1Yi1jb3JlL2Rpc2svLmRlcHMtdXRpbC9saWJncnVibW9kc19hLW1kcmFpZDF4X2xpbnV4
LlRwbyAtYyAtbyBncnViLWNvcmUvZGlzay9saWJncnVibW9kc19hLW1kcmFpZDF4X2xpbnV4
Lm8gYHRlc3QgLWYgJ2dydWItY29yZS9kaXNrL21kcmFpZDF4X2xpbnV4LmMnIHx8IGVjaG8g
Jy4vJ2BncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jDQoJZ3J1Yi1jb3JlL2Rpc2sv
bWRyYWlkMXhfbGludXguYzogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9tZHJhaWRfZGV0ZWN04oCZ
Og0KCWdydWItY29yZS9kaXNrL21kcmFpZDF4X2xpbnV4LmM6MTgxOjE1OiBlcnJvcjogYXJy
YXkgc3Vic2NyaXB0IDx1bmtub3duPiBpcyBvdXRzaWRlIGFycmF5IGJvdW5kcyBvZiDigJhn
cnViX3VpbnQxNl90WzBd4oCZIHtha2Eg4oCYc2hvcnQgdW5zaWduZWQgaW50WzBd4oCZfSBb
LVdlcnJvcj1hcnJheS1ib3VuZHNdDQoJICAxODEgfCAgICAgIChjaGFyICopICZzYi5kZXZf
cm9sZXNbZ3J1Yl9sZV90b19jcHUzMiAoc2IuZGV2X251bWJlcildDQoJICAgICAgfCAgICAg
ICAgICAgICAgIF5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+
fn5+DQoJZ3J1Yi1jb3JlL2Rpc2svbWRyYWlkMXhfbGludXguYzo5ODoxNzogbm90ZTogd2hp
bGUgcmVmZXJlbmNpbmcg4oCYZGV2X3JvbGVz4oCZDQoJICAgOTggfCAgIGdydWJfdWludDE2
X3QgZGV2X3JvbGVzWzBdOyAvKiBSb2xlIGluIGFycmF5LCBvciAweGZmZmYgZm9yIGEgc3Bh
cmUsIG9yIDB4ZmZmZSBmb3IgZmF1bHR5LiAgKi8NCgkgICAgICB8ICAgICAgICAgICAgICAg
ICBefn5+fn5+fn4NCglncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jOjEyNzozMzog
bm90ZTogZGVmaW5lZCBoZXJlIOKAmHNi4oCZDQoJICAxMjcgfCAgICAgICBzdHJ1Y3QgZ3J1
Yl9yYWlkX3N1cGVyXzF4IHNiOw0KCSAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBefg0KCWNjMTogYWxsIHdhcm5pbmdzIGJlaW5nIHRyZWF0ZWQgYXMgZXJyb3Jz
DQoJbWFrZVsyXTogKioqIFtNYWtlZmlsZTo3MDU5OiBncnViLWNvcmUvZGlzay9saWJncnVi
bW9kc19hLW1kcmFpZDF4X2xpbnV4Lm9dIEVycm9yIDENCgltYWtlWzJdOiBMZWF2aW5nIGRp
cmVjdG9yeSAnL3Vzci9sb2NhbC9zcmMvZ3J1YicNCgltYWtlWzFdOiAqKiogW01ha2VmaWxl
OjExOTIwOiBhbGwtcmVjdXJzaXZlXSBFcnJvciAxDQoJbWFrZVsxXTogTGVhdmluZyBkaXJl
Y3RvcnkgJy91c3IvbG9jYWwvc3JjL2dydWInDQoJbWFrZTogKioqIFtNYWtlZmlsZTozNzcy
OiBhbGxdIEVycm9yIDINCg0KDQprbm93bi9leHBlY3RlZCBpc3N1ZT8gYnVnLXdvcnRoeT8g
IG9yIHN0aWxsIHRvbyBlYXJseSBmb3IgR0NDMTAgaXNzdWVzPw0KDQoNCg0K

