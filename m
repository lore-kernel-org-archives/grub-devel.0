Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zwgrs-0000R8-CR
	for mharc-grub-devel@gnu.org; Wed, 11 Nov 2015 20:40:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zwgrp-0000Q2-66
	for grub-devel@gnu.org; Wed, 11 Nov 2015 20:40:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zwgrl-0008Io-Sn
	for grub-devel@gnu.org; Wed, 11 Nov 2015 20:40:01 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:36948)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zwgrl-0008Ij-KD
	for grub-devel@gnu.org; Wed, 11 Nov 2015 20:39:57 -0500
Received: by wmww144 with SMTP id w144so68244809wmw.0
	for <grub-devel@gnu.org>; Wed, 11 Nov 2015 17:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=dCJ3ieElPfAtH7rozx9InAn+AuPglXhPks+Ru0Xonnw=;
	b=rB6XUbfEI9nlZUaaly0pkYQTGUPW0XO1JokgNXXGiY/E1jeAn8O08xgSVJEXPTgKlU
	Wm5wxI7WpI4TjBX3giwBMMGjKSSWXQwNIoOVF8fu73EsFdh6u8EOM8oN+1N+J/rE9JeZ
	MjDyjM4kJkkJTxPeeuNaYc4j+6Mxu7O9unKRWfQy1tBXfBoHLWbfQh/7ZT0Y5WC+Ycb/
	3VU9LOz11vUuq7L79Th5omnpuFrggz9w8grz3lDdE9TbZlAA/pqkIgarg5rDMwkHjSxD
	qD4hQR/O9o81nJEaNND8LOfncIy5w8baCsdG0aKyl3VrMyE3n1Wgxibp1xt0BDBEFtAd
	XODg==
MIME-Version: 1.0
X-Received: by 10.28.211.143 with SMTP id k137mr14937870wmg.49.1447292396797; 
	Wed, 11 Nov 2015 17:39:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 11 Nov 2015 17:39:56 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Wed, 11 Nov 2015 17:39:56 -0800 (PST)
In-Reply-To: <1447288572-10921-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
References: <1447288572-10921-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
Date: Thu, 12 Nov 2015 02:39:56 +0100
Message-ID: <CAEaD8JOd6tdafACK+rKOUSa9HoYpf363P3HS37cdvjo_K1wSNQ@mail.gmail.com>
Subject: Re: [PATCH v5] ofdisk: add sas disks to the device list
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114683d432838305244e052c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Thu, 12 Nov 2015 01:40:03 -0000

--001a114683d432838305244e052c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Other than small comment inline go ahead

Le 12 nov. 2015 1:36 AM, "Paulo Flabiano Smorigo" <
pfsmorigo@linux.vnet.ibm.com> a =C3=A9crit :

>

> Changes:

> - using sizeof ("/disk@7766554433221100");

> - grub_uint64_t *table;

> +          grub_snprintf (bufptr, sizeof ("/disk@7766554433221100"),

> +                        "/disk@%" PRIxGRUB_UINT64_T, *(table + i));

table[i] is cleaner

--001a114683d432838305244e052c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Other than small comment inline go ahead</p><p>Le=C2=A012 nov. 2015 1:36=
 AM, &quot;Paulo Flabiano Smorigo&quot; &lt;<a href=3D"mailto:pfsmorigo@lin=
ux.vnet.ibm.com">pfsmorigo@linux.vnet.ibm.com</a>&gt; a =C3=A9crit=C2=A0:</=
p><p>&gt;</p><p>&gt; Changes:</p><p>&gt; - using sizeof (&quot;/disk@776655=
4433221100&quot;);</p><p>&gt; - grub_uint64_t *table;</p><p>&gt; +=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_snprintf (bufptr, sizeof (&quot;/disk@7766=
554433221100&quot;),</p><p>&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;/disk@%&quot; PRIxGRUB_UINT=
64_T, *(table + i));</p><p>table[i] is cleaner</p>

--001a114683d432838305244e052c--

