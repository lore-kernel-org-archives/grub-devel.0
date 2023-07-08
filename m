Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8Pj-0003SH-1B
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:55:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Ph-0003LC-Ix
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:55:53 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Pf-0007ew-VK
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:55:53 -0400
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-76547539775so222128185a.3
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:55:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824551; x=1691416551;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=kObzQByvq84/8KaYAqZgrRksPfBUmNRt0aUBpPNtwJk=;
 b=P3P2x3g3448dBm6MAt3jwDZ9QXBv0Wz6D2Fsci21YfHgeRhKhXs9qbbdXowTnCwJWi
 ui7qMwhjC/zGLfVVt651KWMkZO/0vqe3vkbZg5vezcpbEVdIWsGjCg5P/NPCyAnzY5vF
 PH18UnPh6kVAiRDu6Sl3iAYZ0fYiRFr99aPagaL2TZuHrYaLeElwBq7fGdDy+bLdYjDv
 2pxpfmeaudVXvCJ5v+Ic2dxi8Fmg6nza1syLQbq65LgRb1p79fvH64EamfmUrjbjFvIU
 ngyRvfPMp8n8ROWpIx0zjXqXOys2wDzyomlPQsO/i22h/g1420b4G1hs7bXK2hfrYkTQ
 xBAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824551; x=1691416551;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kObzQByvq84/8KaYAqZgrRksPfBUmNRt0aUBpPNtwJk=;
 b=kaTy4cDh6pJ/7a3jp29KU3lIGQN0pRT/CnHci7cFor3N/1COeSa8It4YU4idP17Yod
 p8EGKVBwbubseVZ8q6WaKy/7D/3dFK2QjOcMXPaxvGiJDbXBvDzkmMHsioQA2NmE69aR
 Unnp7AHJVcUpjP8FeNoCISPZLbwXvh5oax97ZN76LYD7JWDAEqVGj2Ny31HRN7bGRrGl
 9zNLHh+Q56/icvboST1xu4YYxL2f7cbdK/8te2LAWANWwTOQm/BozgHOzE7T/cxFHHnE
 OXlLvYA/z26eg/0BG/hrzeiKGhbbjqYefnDxFQSQpHGt4JnBR2FQICA9tVeRjsnwF+ui
 1OJg==
X-Gm-Message-State: ABy/qLZe8Prb2V15XPXi2EKV0LCFM7ukTlWpKZaf51C9qd8XGzKxwDqg
 8wHte9W0r3rTE4woCMAlfyR/btsI93upTvclFuXd56+dFRI=
X-Google-Smtp-Source: APBJJlHh6o0AmgKYZwVChA9bcwwoayGkV1abIBUv1kdf2q6uJJ5JRqoPl4RMuZBzDSq3FCFSgx+QWIUTYmubiX3Mk8M=
X-Received: by 2002:a37:9384:0:b0:766:fe00:7df with SMTP id
 v126-20020a379384000000b00766fe0007dfmr5834022qkd.42.1688824550467; Sat, 08
 Jul 2023 06:55:50 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:55:40 +0200
Message-ID: <CAEaD8JOe3a491vNGJXgpGkHWK9m=iun9S867Jybc0hsQaU-9tw@mail.gmail.com>
Subject: [PATCH 3/4] Don't iterate over null objsets
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006baf5c05fffa1b97"
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=phcoder@gmail.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 08 Jul 2023 13:55:53 -0000

--0000000000006baf5c05fffa1b97
Content-Type: multipart/alternative; boundary="0000000000006baf5a05fffa1b95"

--0000000000006baf5a05fffa1b95
Content-Type: text/plain; charset="UTF-8"



--0000000000006baf5a05fffa1b95
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000006baf5a05fffa1b95--

--0000000000006baf5c05fffa1b97
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0003-ZFS-Don-t-iterate-over-null-objsets.patch"
Content-Disposition: attachment; 
	filename="0003-ZFS-Don-t-iterate-over-null-objsets.patch"
Content-Transfer-Encoding: base64
Content-ID: <18935c96750bc8cd4af1>
X-Attachment-Id: 18935c96750bc8cd4af1

RnJvbSAyOTNmMGI4Y2EwNTliZDc2ZmE0NjcwOWRjMDZhZmUwY2NkM2JjZDkwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCA2IEp1bCAyMDIzIDE3OjEzOjUwICswMjAwClN1YmplY3Q6IFtQQVRDSCAz
LzRdIFpGUzogRG9uJ3QgaXRlcmF0ZSBvdmVyIG51bGwgb2Jqc2V0cwoKUmVhZGluZyB0aGVtIGlz
IGhhcm1sZXNzIGJ1dCB1c2VsZXNzIGFzIHRoZXkgYXJlIGVtcHR5IGJ5IGRlZmluaXRpb24KClNp
Z25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0K
IGdydWItY29yZS9mcy96ZnMvemZzLmMgfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy96ZnMvemZzLmMgYi9ncnViLWNvcmUv
ZnMvemZzL3pmcy5jCmluZGV4IGJkNDlkZGI5ZS4uMjIxYzkxNGNiIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvZnMvemZzL3pmcy5jCisrKyBiL2dydWItY29yZS9mcy96ZnMvemZzLmMKQEAgLTQxNTcs
NiArNDE1Nyw5IEBAIGl0ZXJhdGVfemFwX2ZzIChjb25zdCBjaGFyICpuYW1lLCBncnViX3VpbnQ2
NF90IHZhbCwKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyBp
bmZvOwogCisgIGlmIChuYW1lWzBdID09IDAgJiYgdmFsID09IDApCisgICAgcmV0dXJuIDA7CisK
ICAgZG5vZGVfZW5kX3QgbWRuOwogICBlcnIgPSBkbm9kZV9nZXQgKCYoY3R4LT5kYXRhLT5tb3Mp
LCB2YWwsIDAsICZtZG4sIGN0eC0+ZGF0YSk7CiAgIGlmIChlcnIpCi0tIAoyLjM5LjIKCg==
--0000000000006baf5c05fffa1b97--

