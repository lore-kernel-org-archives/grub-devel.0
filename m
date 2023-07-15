Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qKmac-0004K9-74
	for mharc-grub-devel@gnu.org; Sat, 15 Jul 2023 17:14:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKmaa-0004Jt-Ty
 for grub-devel@gnu.org; Sat, 15 Jul 2023 17:14:04 -0400
Received: from mail-io1-xd2e.google.com ([2607:f8b0:4864:20::d2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKmaZ-0002tK-K9
 for grub-devel@gnu.org; Sat, 15 Jul 2023 17:14:04 -0400
Received: by mail-io1-xd2e.google.com with SMTP id
 ca18e2360f4ac-77ac14ff51bso126018339f.3
 for <grub-devel@gnu.org>; Sat, 15 Jul 2023 14:14:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689455641; x=1692047641;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=glAuq421AChMCHLiedECX8TD+EINBOVFkzmvzx+bElg=;
 b=og81lpG+q+EOf6GBlQpeceEY2hcvlLGllrYZHckFI3nDEHL+mf0jDaZrcYhATod6eU
 u7zgLAN+JPywJwLjktdvT+9vhjOTuBezN4itRtdt/yBldHU0B/f/FH+FWwU8pCHtvrA8
 LH3P4oHhR6BlpIC9IJxwP+yiVqJyl7K6wtJ+DxPWHoEv+Ii3AMBTLqkTdosKSjpqdG9S
 CB6BC98de0AFwakg30FoND752mfqB37S7OfngEH0neC5PSr+Ny+yDik5JvmYbPMzTN0n
 TieZymEtC/eFejUClXE4ByzHBtTsFo4SN7mRmYJJeIIFzLrPLlNTqRm+M8B/jQ/mRWef
 uE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689455641; x=1692047641;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=glAuq421AChMCHLiedECX8TD+EINBOVFkzmvzx+bElg=;
 b=NTBy/o4oD3sgszMfez7pWdv5/GAz7hx2P97ca0vIfgGcFuH7gTaBluUyGQC6tHM0w7
 I435woIlpOKc2j7GbIVSP4szQHa3Hv2JeMHVSn07Hyix3FSZ1A3itP1nb38rar1wyshw
 LQabEJWvfmjYAewKO9yn0ZjKaqnexBBNNanhQczjF9/r7+0DNi5fqrU4eGrHLpxzYslP
 4ZadH/eeRu5wmO304pS1c0j3Fu6PGHyfyWy/Y5J23W6U7xRQQc5/bXA0DYqU+uPUrinj
 fItnvfYkN35xv7cg3NpTAG35Ym/9wdg/vF6s71dlS5umy7wzR4ene0V2TAk/3w8LL9xg
 hz8Q==
X-Gm-Message-State: ABy/qLb8W+UrbkZlGpmwWQobg+mkLiA3VjqTh0EX5wtqBgG2bsg4o+G4
 gztb+imuvYZGY+E46ECYRqtNB/Fm09hZiasnTwpQk90Jr8A=
X-Google-Smtp-Source: APBJJlHEgPdF40NtIGYhvnMaWbvA8zLqEjmWlX3CHQHaJfxuddTt0hx03mvqEt0vHUOxssXsHQoUrJdXtg3V4ltHNKk=
X-Received: by 2002:a6b:700e:0:b0:783:72b9:ed67 with SMTP id
 l14-20020a6b700e000000b0078372b9ed67mr8341082ioc.10.1689455641321; Sat, 15
 Jul 2023 14:14:01 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 15 Jul 2023 23:13:50 +0200
Message-ID: <CAEaD8JO6HMswxWfw0FPJG=kWpY7FraicOYS3zGzr0bHt9OD1fA@mail.gmail.com>
Subject: Commit 7aab03418ec6a9b991aa44416cb2585aff4e7972 broke zfs-bootfs
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000005d66be06008d0bd6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2e;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd2e.google.com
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
X-List-Received-Date: Sat, 15 Jul 2023 21:14:05 -0000

--0000000000005d66be06008d0bd6
Content-Type: text/plain; charset="UTF-8"

grub_file_get_device_name returns NULL in 2 cases:
* Error
* Implicit root
The commit in question has broken implicit root specification support. The
commit needs to be reverted.

--0000000000005d66be06008d0bd6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">grub_file_get_device_name returns NULL in 2 cases:<div di=
r=3D"auto">* Error</div><div dir=3D"auto">* Implicit root</div><div dir=3D"=
auto">The commit in question has broken implicit root specification support=
. The commit needs to be reverted.</div></div>

--0000000000005d66be06008d0bd6--

