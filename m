Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pifDu-0003b9-8N
	for mharc-grub-devel@gnu.org; Sat, 01 Apr 2023 13:41:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <weuioy@proton.me>) id 1pie3T-0007cE-1P
 for grub-devel@gnu.org; Sat, 01 Apr 2023 12:26:16 -0400
Received: from mail-40141.protonmail.ch ([185.70.40.141])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <weuioy@proton.me>) id 1pie3Q-0003vg-FO
 for grub-devel@gnu.org; Sat, 01 Apr 2023 12:26:14 -0400
Date: Sat, 01 Apr 2023 16:25:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail; t=1680366366; x=1680625566;
 bh=G2RfFcJLL8J3kzIWIaLYvUuJLaiWgJfj9pfRKTvrOv8=;
 h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Nhf6d7u3p2Ev890Ax3zKdFmmgC73wj46WEMLiCzFW/7dXA2m3Q1LzCCkt1CQBzvoT
 LdNerBr2sdjaJiRFZA27SgtSM4hCGx+AD+JZXYRwwznZsHfNzJS20RQHAW1nL/g+qr
 mHPJsh2vgQXbzb7XjWue4N5hgjuh8vN5U9ODYax/RNXnhYxZ/cG4QRzzV9fhZALL/t
 RLuqsojIcWGtGEB0BjMn0yOCRkd3Yg2ICO+oKsE+vJzzLjZDKqJqK0tJk51mXtVJRG
 FzEnrrKDtPrrVhVvcIMVdJUw2mbOvuDJV8/EQOlYpvlWlD9k4Dh631NSEByPa8/5nx
 B5e7FyLSRji8Q==
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
From: weuioy <weuioy@proton.me>
Subject: ZFS encryption support clarification
Message-ID: <pZeWGOMxV-IGaxCDtC5DOTL0rHuAYIiv0Zg3tSXbFrjekzlDR2mHDnLB_BxIeJT8jAQODcd-TqL2-B1XIqSni_ofefONw2Q5q9LvAPpRlF8=@proton.me>
Feedback-ID: 70375893:user:proton
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary="b1_C24A75ewVSOwAZN0w2ami5mULkspC1cXQiiGdcynM"
Received-SPF: pass client-ip=185.70.40.141; envelope-from=weuioy@proton.me;
 helo=mail-40141.protonmail.ch
X-Spam_score_int: 0
X-Spam_score: -0.1
X-Spam_bar: /
X-Spam_report: (-0.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HK_RANDOM_ENVFROM=0.999, HK_RANDOM_FROM=1, HTML_MESSAGE=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 01 Apr 2023 13:40:58 -0400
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
X-List-Received-Date: Sat, 01 Apr 2023 16:26:16 -0000

This is a multi-part message in MIME format.

--b1_C24A75ewVSOwAZN0w2ami5mULkspC1cXQiiGdcynM
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: base64

R1JVQjIgbWFudWFsIGRlY2xhcmVzIHN1cHBvcnQ6ClpGUyAoaW5jbHVkaW5nIGx6amIsIGd6aXAs
IHpsZSwgbWlycm9yLCBzdHJpcGUsIHJhaWR6MS8yLzMgYW5kIGVuY3J5cHRpb24gaW4gQUVTLUND
TSBhbmQgQUVTLUdDTSkKCkJ1dCBncnViLW1vdW50IGZhaWxzIHRvIG1vdW50IGFuIGVuY3J5cHRl
ZCBkYXRhc2V0IG1hZGUgaW4gT3BlblpGUy4gSXMgaXQgZW50aXJlbHkgbWlzbGVhZGluZyBvciB0
aGUgZW5jcnlwdGlvbiBzdXBwb3J0IGlzIHNvbWVob3cgbGltaXRlZD8gSXQgd291bGQgYmUgbmlj
ZSBpZiBtYW51YWwgYmUgbW9yZSBwcmVjaXNlIG9uIHRoYXQu

--b1_C24A75ewVSOwAZN0w2ami5mULkspC1cXQiiGdcynM
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0
cHg7IGNvbG9yOiByZ2IoMCwgMCwgMCk7Ij5HUlVCMiBtYW51YWwgZGVjbGFyZXMgc3VwcG9ydDo8
L2Rpdj48ZGl2IHN0eWxlPSJmb250LWZhbWlseTogQXJpYWwsIHNhbnMtc2VyaWY7IGZvbnQtc2l6
ZTogMTRweDsgY29sb3I6IHJnYigwLCAwLCAwKTsiPjxlbT5aRlM8L2VtPiAoaW5jbHVkaW5nIGx6
amIsIGd6aXAsDQp6bGUsIG1pcnJvciwgc3RyaXBlLCByYWlkejEvMi8zIGFuZCBlbmNyeXB0aW9u
IGluIEFFUy1DQ00gYW5kIEFFUy1HQ00pPC9kaXY+PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFy
aWFsLCBzYW5zLXNlcmlmOyBmb250LXNpemU6IDE0cHg7IGNvbG9yOiByZ2IoMCwgMCwgMCk7Ij48
YnI+PC9kaXY+PGRpdiBzdHlsZT0iZm9udC1mYW1pbHk6IEFyaWFsLCBzYW5zLXNlcmlmOyBmb250
LXNpemU6IDE0cHg7IGNvbG9yOiByZ2IoMCwgMCwgMCk7Ij5CdXQgZ3J1Yi1tb3VudCBmYWlscyB0
byBtb3VudCBhbiBlbmNyeXB0ZWQgZGF0YXNldCBtYWRlIGluIE9wZW5aRlMuIElzIGl0IGVudGly
ZWx5IG1pc2xlYWRpbmcgb3IgdGhlIGVuY3J5cHRpb24gc3VwcG9ydCBpcyBzb21laG93IGxpbWl0
ZWQ/IEl0IHdvdWxkIGJlIG5pY2UgaWYgbWFudWFsIGJlIG1vcmUgcHJlY2lzZSBvbiB0aGF0Ljxi
cj48L2Rpdj4=


--b1_C24A75ewVSOwAZN0w2ami5mULkspC1cXQiiGdcynM--


