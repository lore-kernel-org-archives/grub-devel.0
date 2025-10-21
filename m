Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA1DFCCD184
	for <grub-devel@archiver.kernel.org>; Tue, 21 Oct 2025 14:34:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBDRJ-00088E-Kj; Tue, 21 Oct 2025 10:34:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joseph@zeronsoftn.com>)
 id 1vB8Q3-0001ne-My
 for grub-devel@gnu.org; Tue, 21 Oct 2025 05:12:41 -0400
Received: from mail.zeronsoftn.com ([125.131.127.16] helo=mx.zeronsoftn.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joseph@zeronsoftn.com>)
 id 1vB8Py-000564-30
 for grub-devel@gnu.org; Tue, 21 Oct 2025 05:12:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zeronsoftn.com;
 s=201906; t=1761037937;
 bh=fE/gyGzuV+tLAcatGjPuxnQViLhcOiZeY1RxE05OMV0=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=x4kdpYaBSmWsfTHCIZATG1yLMQ7hXVN82Ywl0EtA5IoUoEwT34tsv8d6VUCl5HJqP
 iqGq3CTKpokcNm974zlhZfkSekNH1t9ceYtLKbUhUp4iCecwy7Wa53HiGknksDvg4U
 VT9fzrFGnvWhFgCgZZMyBaRO/SA3OrDPphcxsCWhRDGf2ghJkNZtAmwudGWr6+6Bu6
 sEyJ3dH90Ol0QvzZPJ8nDjdHLwTk7ubXMFY0fIp4z2jU+5I3vuRH6LFH0XOeAe0NPc
 E3cg7jJWKITNChiLtvLZtiTtGyl2mK+bfuYAIk+lxfsjNB5NkxzVOMbRxCN7RChHYX
 5wV2QglvBrXHw==
MIME-Version: 1.0
Date: Tue, 21 Oct 2025 18:12:16 +0900
To: daniel.kiper@oracle.com
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
In-Reply-To: <20250218180119.16617-49-daniel.kiper@oracle.com>
Message-ID: <e5ef78164c154cbe964c38aea007a4b2@zeronsoftn.com>
X-Sender: joseph@zeronsoftn.com
Received-SPF: pass client-ip=125.131.127.16;
 envelope-from=joseph@zeronsoftn.com; helo=mx.zeronsoftn.com
X-Spam_score_int: 0
X-Spam_score: -0.0
X-Spam_bar: /
X-Spam_report: (-0.0 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, HTML_IMAGE_ONLY_08=1.651, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_REMOTE_IMAGE=0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 21 Oct 2025 10:34:14 -0400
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
From: Joseph Lee via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: joseph@zeronsoftn.com, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============7604800029196592009=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7604800029196592009==
Content-Type: multipart/alternative;
 boundary="=_7056cb16eb83e3598be455b7f91ff203"

--=_7056cb16eb83e3598be455b7f91ff203
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=US-ASCII;
 format=flowed

Hello,

Are there any plans to re-add NTFS?

We have software that boots from NTFS volumes via files (vmlinuz & 
rootfs.sqfs) in grub.
However, this update broke our functionality.

Regards,
Lee.
--=_7056cb16eb83e3598be455b7f91ff203
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html; =
charset=3DUTF-8"></head><body style=3D"font-size: 10pt; font-family: =
Verdana,Geneva,sans-serif">
<p>Hello,</p>
<div><span>Are there any plans to=
 re-add NTFS?</span></div>
<div><span>&nbsp;</span></div>
<div><span>We have software that boots from NTFS volumes via files (vmlinuz=
 &amp; rootfs.sqfs) in grub.</span></div>
<div><span>However, this update =
broke our functionality.</span></div>
<div>&nbsp;</div>
<div><span>Regards,</span></div>
<div><span>Lee.</span></div>


<div><br><br><br><img src=3D"https://mail.zeronsoftn.=
com/mthumbnail/6266bf92-25a7-4603-ab91-5dde402488a1.png" =
style=3D"max-height: 32px"></div></body></html>

--=_7056cb16eb83e3598be455b7f91ff203--



--===============7604800029196592009==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7604800029196592009==--


