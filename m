Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jH84f-00061M-9I
	for mharc-grub-devel@gnu.org; Wed, 25 Mar 2020 11:36:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44679)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jH84b-0005x0-WE
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:36:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jH84Z-0004iR-Jx
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:36:05 -0400
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c]:36712)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jH84Z-0004hT-DL
 for grub-devel@gnu.org; Wed, 25 Mar 2020 11:36:03 -0400
Received: by mail-pf1-x42c.google.com with SMTP id i13so1209168pfe.3
 for <grub-devel@gnu.org>; Wed, 25 Mar 2020 08:36:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=ZfLKlP+C9mN8IQs8qRqRQBTwIyUhItY0MNs0RZBqoTQ=;
 b=V3tZm3diK+Ns0sZq76Gd+vev75qweJKi0u7UW8jJ4A33hrLEeB4a2j8Iz0BHCdnkz1
 CIKqyzCbO2dhB3L2lG6IpyrcW0mYJW+mTQzMySf25P6Bc8KviM3zMSGOKc6tZWQG8nOM
 hSev8qxDQ2L6z1dGlyouTEqG8RSUqVdJzPKMXh/ix9MlweD9PZ0b6RcImBEf0Zr+Kd5y
 5sKrVuO33+2ef7gc2aDQIad9mctgtzp+wtCZbRtjRmT8uYhWTxSDfyIwNK1B2bzjuwgI
 Mk+fGOLZhJOjSy98q8fm/xKmLA5WxihiKitjR6875+B4auVW6G6vO0ic1IUHmaMVRoH6
 APRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:cc:references:from
 :message-id:date:user-agent:mime-version:in-reply-to
 :content-language:content-transfer-encoding;
 bh=ZfLKlP+C9mN8IQs8qRqRQBTwIyUhItY0MNs0RZBqoTQ=;
 b=nZvYR6Qzqff/Lqb3oLTFkJofJeF72AnwD8mxoPqifibPtENzHZ0Bk5vPn3qYhXO41p
 I3yNxd1corAjg+TzDQKZyDX7RaQrJgGj5aVZtiEa+aycdyo3BIaRn/unWnXX+vt16WST
 0XQ8rw9oy8NeBSKM89h9727efP02VQEfAAs+dfJNKyCc5fp35tjvKQv5vBrg77SUetgL
 YFh5Rmad3So9ObU84GNN8ekpSoSzDjRCVbaQQW7ve9Wwv5IVIc4IVDmLLFgdDNKPAD8Z
 VlrJuDKScweEdfJvgfFaYj9aMrFYzXMN/hxJ35R6Hb7TBxv54xi+2ZqliGqHClpbVxOF
 WGVQ==
X-Gm-Message-State: ANhLgQ2EdPA+jJ6Ry5fZxrhjnuEzyxKSQu0+WrOZDbq0Zz3EdSZ/JIJO
 rf2Z6ihpMYy1we5s3UAMwJ4=
X-Google-Smtp-Source: ADFU+vu1mhJoe/6Y2QGuk8Ua6soCYvHBF2VCO6M/I1Anf5vCODq+1/m5ufVbuOv66ZyBwNvh+aOjyQ==
X-Received: by 2002:aa7:9711:: with SMTP id a17mr4222550pfg.143.1585150560743; 
 Wed, 25 Mar 2020 08:36:00 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id x188sm19137206pfx.198.2020.03.25.08.35.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 25 Mar 2020 08:35:59 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: disk/mdraid1x_linux.c:181:15: warning: array subscript ...
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>
Cc: pmenzel@molgen.mpg.de
References: <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
 <9634719282783168194@scdbackup.webframe.org> <20200325072728.GA13446@mercury>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <4529f884-f8d0-1cf5-0331-0c76d1b5e4bc@gmail.com>
Date: Wed, 25 Mar 2020 08:35:58 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <20200325072728.GA13446@mercury>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::42c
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
X-List-Received-Date: Wed, 25 Mar 2020 15:36:08 -0000

T24gMy8yNS8yMCAxMjoyNyBBTSwgTWljaGFlbCBDaGFuZyB3cm90ZToNCj4gSXQgd291bGQg
YmUgZ3JlYXQgaWYgeW91IGNhbiBoZWxwIHRvIHRlc3QgcGF0Y2ggdG8gc29sdmUgdGhlIGJ1
aWxkDQo+IHByb2JsZW0gZm9yIGdjYy0xMCBpbiB5b3VyIHN5c3RlbSBvciBub3QuDQoNCndp
dGggeW91ciBwYXRjaGVzLCBubyBpbW1lZGlhdGUgbWRyYWlkMXggb3IgemZzIGJ1aWxkIGVy
cm9ycw0Kb25lIGRvZXMgc3VyZmFjZSwgbm93LCBmb3IgbnRmc2NvbXAgLi4uDQoNCmdjYyAt
LXZlcnNpb24NCglnY2MgKFNVU0UgTGludXgpIDEwLjAuMSAyMDIwMDMyMCAoZXhwZXJpbWVu
dGFsKSBbcmV2aXNpb24gN2Q0NTQ5YjJjZDIwOWViNjIxNDUzY2UxM2JlN2ZmZDg0ZmZhNzIw
YV0NCg0KY2QgZ3J1Yg0KZ2l0IGxvZyAtbjENCiAgICAgIDEgY29tbWl0IDU1MmM5ZmQwODEy
MmEzMDM2YzcyNGNlOTZkZmU2OGFhMmY3NTcwNWYgKEhFQUQgLT4gbWFzdGVyLCBvcmlnaW4v
bWFzdGVyLCBvcmlnaW4vSEVBRCkNCiAgICAgIDIgQXV0aG9yOiBQYXRyaWNrIFN0ZWluaGFy
ZHQgPHBzQHBrcy5pbT4NCiAgICAgIDMgRGF0ZTogICBTYXQgTWFyIDcgMTc6Mjk6MDkgMjAy
MCArMDEwMA0KDQpwYXRjaCAtcDEgPCAvdG1wL2dydWJfcGF0Y2hlcy8wMDAxLW1kcmFpZDF4
X2xpbnV4LUZpeC1nY2MxMC1lcnJvci1XZXJyb3ItYXJyYXktYm91bmRzLnBhdGNoDQoJcGF0
Y2hpbmcgZmlsZSBncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jDQpwYXRjaCAtcDEg
PCAvdG1wL2dydWJfcGF0Y2hlcy8wMDAyLXpmcy1GaXgtZ2NjMTAtZXJyb3ItV2Vycm9yLXpl
cm8tbGVuZ3RoLWJvdW5kcy5wYXRjaA0KCXBhdGNoaW5nIGZpbGUgZ3J1Yi1jb3JlL2ZzL3pm
cy96ZnMuYw0KCXBhdGNoaW5nIGZpbGUgaW5jbHVkZS9ncnViL3pmcy96YXBfbGVhZi5oDQoN
CnVuc2V0IENDIENQUA0KLi9ib290c3RyYXANCi4vYXV0b2dlbi5zaA0KLi9jb25maWd1cmUN
Cm1ha2UgVj0xIC1qJHtDT1JFU30NCgkuLi4NCgltYWtlWzJdOiBFbnRlcmluZyBkaXJlY3Rv
cnkgJy91c3IvbG9jYWwvc3JjL2dydWInDQoJZ2NjIC1ESEFWRV9DT05GSUdfSCAtSS4gIC1X
YWxsIC1XIC1ER1JVQl9VVElMPTEgLURfRklMRV9PRkZTRVRfQklUUz02NCAtSS4vaW5jbHVk
ZSAtREdSVUJfRklMRT1cImdydWItY29yZS9mcy9udGZzY29tcC5jXCIgLUkuIC1JLiAtSS4g
LUkuIC1JLi9pbmNsdWRlIC1JLi9pbmNsdWRlIC1JLi9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1ncnViL3NyYy8gIC1JLi9ncnViLWNvcmUvbGliL21pbmlsem8gLUkuL2dydWItY29yZS9s
aWIveHplbWJlZCAtSS4vZ3J1Yi1jb3JlL2xpYi96c3RkIC1ETUlOSUxaT19IQVZFX0NPTkZJ
R19IIC1PMyAtV2FsbCAtZnN0YWNrLXByb3RlY3Rvci1zdHJvbmcgLWZ1bndpbmQtdGFibGVz
IC1mYXN5bmNocm9ub3VzLXVud2luZC10YWJsZXMgLWZtZXNzYWdlLWxlbmd0aD0wIC1ncmVj
b3JkLWdjYy1zd2l0Y2hlcyAtbWFyY2g9bmF0aXZlIC1tdHVuZT1uYXRpdmUgLURfRk9SVElG
WV9TT1VSQ0U9MiAtRF9GSUxFX09GRlNFVF9CSVRTPTY0IC1XYWxsIC1XIC1Xc2hhZG93IC1X
cG9pbnRlci1hcml0aCAtV3VuZGVmIC1XY2hhci1zdWJzY3JpcHRzIC1XY29tbWVudCAtV2Rl
cHJlY2F0ZWQtZGVjbGFyYXRpb25zIC1XZGlzYWJsZWQtb3B0aW1pemF0aW9uIC1XZGl2LWJ5
LXplcm8gLVdmbG9hdC1lcXVhbCAtV2Zvcm1hdC1leHRyYS1hcmdzIC1XZm9ybWF0LXNlY3Vy
aXR5IC1XZm9ybWF0LXkyayAtV2ltcGxpY2l0IC1XaW1wbGljaXQtZnVuY3Rpb24tZGVjbGFy
YXRpb24gLVdpbXBsaWNpdC1pbnQgLVdtYWluIC1XbWlzc2luZy1icmFjZXMgLVdtaXNzaW5n
LWZvcm1hdC1hdHRyaWJ1dGUgLVdtdWx0aWNoYXIgLVdwYXJlbnRoZXNlcyAtV3JldHVybi10
eXBlIC1Xc2VxdWVuY2UtcG9pbnQgLVdzaGFkb3cgLVdzaWduLWNvbXBhcmUgLVdzd2l0Y2gg
LVd0cmlncmFwaHMgLVd1bmtub3duLXByYWdtYXMgLVd1bnVzZWQgLVd1bnVzZWQtZnVuY3Rp
b24gLVd1bnVzZWQtbGFiZWwgLVd1bnVzZWQtcGFyYW1ldGVyIC1XdW51c2VkLXZhbHVlICAt
V3VudXNlZC12YXJpYWJsZSAtV3dyaXRlLXN0cmluZ3MgLVduZXN0ZWQtZXh0ZXJucyAtV3N0
cmljdC1wcm90b3R5cGVzIC1XY2FzdC1hbGlnbiAgLVdleHRyYSAtV2F0dHJpYnV0ZXMgLVdl
bmRpZi1sYWJlbHMgLVdpbml0LXNlbGYgLVdpbnQtdG8tcG9pbnRlci1jYXN0IC1XaW52YWxp
ZC1wY2ggLVdtaXNzaW5nLWZpZWxkLWluaXRpYWxpemVycyAtV25vbm51bGwgLVdvdmVyZmxv
dyAtV3ZsYSAtV3BvaW50ZXItdG8taW50LWNhc3QgLVdzdHJpY3QtYWxpYXNpbmcgLVd2YXJp
YWRpYy1tYWNyb3MgLVd2b2xhdGlsZS1yZWdpc3Rlci12YXIgLVdwb2ludGVyLXNpZ24gLVdt
aXNzaW5nLWluY2x1ZGUtZGlycyAtV21pc3NpbmctcHJvdG90eXBlcyAtV21pc3NpbmctZGVj
bGFyYXRpb25zIC1XZm9ybWF0PTIgLVdlcnJvciAgLWZuby1idWlsdGluIC1Xbm8tdW5kZWYg
LU8zIC1XYWxsIC1mc3RhY2stcHJvdGVjdG9yLXN0cm9uZyAtZnVud2luZC10YWJsZXMgLWZh
c3luY2hyb25vdXMtdW53aW5kLXRhYmxlcyAtZm1lc3NhZ2UtbGVuZ3RoPTAgLWdyZWNvcmQt
Z2NjLXN3aXRjaGVzIC1tYXJjaD1uYXRpdmUgLW10dW5lPW5hdGl2ZSAtTVQgZ3J1Yi1jb3Jl
L2ZzL2xpYmdydWJtb2RzX2EtbnRmc2NvbXAubyAtTUQgLU1QIC1NRiBncnViLWNvcmUvZnMv
LmRlcHMtdXRpbC9saWJncnVibW9kc19hLW50ZnNjb21wLlRwbyAtYyAtbyBncnViLWNvcmUv
ZnMvbGliZ3J1Ym1vZHNfYS1udGZzY29tcC5vIGB0ZXN0IC1mICdncnViLWNvcmUvZnMvbnRm
c2NvbXAuYycgfHwgZWNobyAnLi8nYGdydWItY29yZS9mcy9udGZzY29tcC5jDQoJZ3J1Yi1j
b3JlL2ZzL250ZnNjb21wLmM6IEluIGZ1bmN0aW9uIOKAmHJlYWRfYmxvY2vigJk6DQoJZ3J1
Yi1jb3JlL2ZzL250ZnNjb21wLmM6ODI6MTE6IGVycm9yOiDigJhmbGfigJkgbWF5IGJlIHVz
ZWQgdW5pbml0aWFsaXplZCBpbiB0aGlzIGZ1bmN0aW9uIFstV2Vycm9yPW1heWJlLXVuaW5p
dGlhbGl6ZWRdDQoJICAgODIgfCAgICAgICBpZiAoZmxnICYgMHg4MDAwKQ0KCSAgICAgIHwg
ICAgICAgICAgIF5+fg0KCWdydWItY29yZS9mcy9udGZzY29tcC5jOjc0OjE3OiBub3RlOiDi
gJhmbGfigJkgd2FzIGRlY2xhcmVkIGhlcmUNCgkgICA3NCB8ICAgZ3J1Yl91aW50MTZfdCBm
bGcsIGNudDsNCgkgICAgICB8ICAgICAgICAgICAgICAgICBefn4NCgljYzE6IGFsbCB3YXJu
aW5ncyBiZWluZyB0cmVhdGVkIGFzIGVycm9ycw0KCW1ha2VbMl06ICoqKiBbTWFrZWZpbGU6
NzY0NzogZ3J1Yi1jb3JlL2ZzL2xpYmdydWJtb2RzX2EtbnRmc2NvbXAub10gRXJyb3IgMQ0K
CW1ha2VbMl06IExlYXZpbmcgZGlyZWN0b3J5ICcvdXNyL2xvY2FsL3NyYy9ncnViJw0KCW1h
a2VbMV06ICoqKiBbTWFrZWZpbGU6MTE5MjA6IGFsbC1yZWN1cnNpdmVdIEVycm9yIDENCglt
YWtlWzFdOiBMZWF2aW5nIGRpcmVjdG9yeSAnL3Vzci9sb2NhbC9zcmMvZ3J1YicNCgltYWtl
OiAqKiogW01ha2VmaWxlOjM3NzI6IGFsbF0gRXJyb3IgMg0K

