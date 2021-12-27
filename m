Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n1jFz-0008PV-UQ
	for mharc-grub-devel@gnu.org; Mon, 27 Dec 2021 01:13:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42168)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youling257@gmail.com>)
 id 1n1ihA-0000y9-OC
 for grub-devel@gnu.org; Mon, 27 Dec 2021 00:37:17 -0500
Received: from [2607:f8b0:4864:20::232] (port=36694
 helo=mail-oi1-x232.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youling257@gmail.com>)
 id 1n1ih4-0004N9-O7
 for grub-devel@gnu.org; Mon, 27 Dec 2021 00:37:11 -0500
Received: by mail-oi1-x232.google.com with SMTP id t23so23904581oiw.3
 for <grub-devel@gnu.org>; Sun, 26 Dec 2021 21:37:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=LX1lEs3j9osI8Ewc2kRzdk68FmZsvE1yRnea2C7J9PQ=;
 b=hnD035ExEDxhGAUbUKdT7sAxGJLTAHVcMBE8ZxZCnnyywf9vCoWatODASxpdkWyNpe
 n3Hqhcz5NZRrGlheKTYJVajg4pU5At6lhOishJkwbU1FJfnRZR2qx6IdWo3ICIIBNIs+
 inT+YRjMuycxSuZASEuZ3m79KI8rVCWpGRbwIe2uxGZU2ce/8TW/lZZX+2qkDIz0UFQU
 kvLJhya8Ot4aEyLXUuiJhxP4y0X38DswGJZFgMoENkKt3lrV4T6QiGSMhUhBhXaZg4/Q
 LzcFKzzONHaNS1imdhcTbunYRbgyKhRdIaCHP9PXcytIsVbfGvLYtyw37v+4U+xhkMKE
 Auew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=LX1lEs3j9osI8Ewc2kRzdk68FmZsvE1yRnea2C7J9PQ=;
 b=07gMfeskkwtqEsB9KGJ92AVMkjj4+sEOc6Toro7C39mQAqPgZSrOSr5n+BUv8lwjzu
 NEOxp6orj48onhhNQC1pjugI0GkeR8KYDJX0yQKRyJx0BH/QGWMSneHo2dNwFt4f3FMb
 3OFYckwvuxWziLGeCsIshzzACJPVKBGyoe7uwxJ7eCJpSUHIl2b3V15ABE34EUxITXfE
 L6ATD6s0HRXfhXYdqjUM10D7ybF8HISAf051yRLQ2U0CzS0Rlf6ORWlcGnqRixejPPfF
 0Ir2rrRq5GN8wFA8smCvgnJnDVz5In3CFzD+BiCRn5YbxrwppRXOBsoL0OS2kfsqfcYx
 BBoA==
X-Gm-Message-State: AOAM533HkRqb8BB/HYtFfawGzvBxQQ8AxGJzgdPsIhke/aYy5ek+MxMg
 eMsRNtTD6SLkygecBkYFy7iobCRch/xbcKZfupdKobyP/9IwFG4+
X-Google-Smtp-Source: ABdhPJxfhpUEbHiR6s83gVTllLNqk39cWNqydgH7lew8RqSHe51oP6cOd8GC7s50DYI4Azq6PrCpeGtWuLkZ3XumN0Y=
X-Received: by 2002:aca:3015:: with SMTP id w21mr12171834oiw.50.1640583427777; 
 Sun, 26 Dec 2021 21:37:07 -0800 (PST)
MIME-Version: 1.0
From: youling 257 <youling257@gmail.com>
Date: Mon, 27 Dec 2021 13:36:56 +0800
Message-ID: <CAOzgRdY=ekTgPTczSh=q80GLC36wfsRxbXekovd2R3m-1zruXQ@mail.gmail.com>
Subject: is possible allow GRUB to mount ext4/f2fs filesystems that have the
 casefold feature?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000006fe90005d41a18f3"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::232
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=youling257@gmail.com; helo=mail-oi1-x232.google.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_ENVFROM_END_DIGIT=0.25,
 FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 27 Dec 2021 01:13:14 -0500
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
X-List-Received-Date: Mon, 27 Dec 2021 05:37:18 -0000

--0000000000006fe90005d41a18f3
Content-Type: text/plain; charset="UTF-8"

now, linux kernel ext4/f2fs filesystem can support casefold. i used this
commond to format ext4 filesystem.

mkfs.ext4 -F -O 64bit -L '' -E encoding=utf8 '/dev/block/nvme1n1p1'

but grub can't found vmlinuz and initrd.img on casefold ext4 filesystem.

--0000000000006fe90005d41a18f3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">now, linux kernel ext4/f2fs filesystem can support casefo=
ld. i used this commond to format ext4 filesystem.<div dir=3D"auto"><br><di=
v dir=3D"auto">mkfs.ext4 -F -O 64bit -L &#39;&#39; -E encoding=3Dutf8 &#39;=
/dev/block/nvme1n1p1&#39;</div><div dir=3D"auto"><br></div><div dir=3D"auto=
">but grub can&#39;t found vmlinuz and initrd.img on casefold ext4 filesyst=
em.</div></div></div>

--0000000000006fe90005d41a18f3--

