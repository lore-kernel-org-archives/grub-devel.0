Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JvYph-0001Fn-Rj
	for mharc-grub-devel@gnu.org; Mon, 12 May 2008 10:16:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JvYpf-0001E1-Uu
	for grub-devel@gnu.org; Mon, 12 May 2008 10:16:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JvYpe-0001C2-Dj
	for grub-devel@gnu.org; Mon, 12 May 2008 10:16:51 -0400
Received: from [199.232.76.173] (port=38676 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JvYpe-0001Bw-Bd
	for grub-devel@gnu.org; Mon, 12 May 2008 10:16:50 -0400
Received: from an-out-0708.google.com ([209.85.132.248]:10003)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <isaacmarcos100010@gmail.com>) id 1JvYpd-0005lu-Cy
	for grub-devel@gnu.org; Mon, 12 May 2008 10:16:49 -0400
Received: by an-out-0708.google.com with SMTP id c38so452886ana.84
	for <grub-devel@gnu.org>; Mon, 12 May 2008 07:16:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:to:subject:date:user-agent:cc:references:in-reply-to:x-face:mime-version:content-type:content-transfer-encoding:content-disposition:message-id;
	bh=fFzl9eLa3YZjMlfvAUETn5YjhAGx9evlo0tC6/Wa+0o=;
	b=ALwQ1zGm2J2dSiLYGCurcXdecVx3g2ka3M+pHdNmsgoqtPEVQwU/sH2qJ9idI4IjRi8umgmWLylvlQ/k1lJdLycup0NwdaWAV0i3fjYbIkXVEUakC7S9E546hl9i51KfhAJl0uDBbsbGGJV3dNxSAp6ErUQqH42sac2w/dx5V1U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:to:subject:date:user-agent:cc:references:in-reply-to:x-face:mime-version:content-type:content-transfer-encoding:content-disposition:message-id;
	b=hKgT8tyNpEjos/YKWvUaG6fnEjB9LkY/foRIFtR/yYZv1qcjF7WcoX0eNHttxK9ffU6EpSYS4NA5/wUsMcrDfkexeup1K3knhf0BlZV9ymVwAo9s6EHe2PP3VQEBfY6JCPFHImtaksZopkx5qilNVczJv+OoHi6RzJKh9d40XlQ=
Received: by 10.100.37.20 with SMTP id k20mr8229523ank.5.1210601808897;
	Mon, 12 May 2008 07:16:48 -0700 (PDT)
Received: from dsktop01.iafcg.loc ( [190.75.165.30])
	by mx.google.com with ESMTPS id d21sm13482689and.0.2008.05.12.07.16.46
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 12 May 2008 07:16:48 -0700 (PDT)
From: "Isaac M. Marcos" <isaacmarcos100010@gmail.com>
To: grub-devel@gnu.org
Date: Mon, 12 May 2008 09:46:42 -0430
User-Agent: KMail/1.9.9
References: <200805080454.54578.isaacmarcos100010@gmail.com>
	<200805081153.24513.isaacmarcos100010@gmail.com>
	<1210284927.9311.9.camel@dv>
In-Reply-To: <1210284927.9311.9.camel@dv>
X-Face: x-y\t15800Zgk#"~:Drp1}fo=N%pB*F8(J'>p}vH!s^cOfk.OkJcPPD#tY{V}N3:"-2Y>=?utf-8?q?B=0A=09RudWYi=5BV?=(q[woD:$pX],WnaV2Pp"&mBYiTK3g}RJsiBF<mI:j:.411!]GX-#ZsM"(=?utf-8?q?n=5CdLM=0A=09=3FR=7CJ+A?="=+~22>y3IGy'H<B92"bv+8SdP(jBt!1'eS/(w9]R",U0SZL"N1jn\^}68bmX(=?utf-8?q?Fq=0A=09?="IrCdS*|mA1vM>+&N,g0%lZ5;
	$Ows7Zyv1D2r8s=]C=]6QHY=YyEr\;
	1=F4C76~*(=?utf-8?q?2l=7B9=23=0A=09Z=5Db1dNIHPtCCvypAZi-0=5D=25kTcGn=27x8A=5C=5F-/?=
	=?utf-8?q?7PW8=60?=<n`.yipecolK{0
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200805120946.44036.isaacmarcos100010@gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: Pavel Roskin <proski@gnu.org>
Subject: Re: grub-probe gets a segfault
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 12 May 2008 14:16:52 -0000

On Thursday 08 May 2008 17:45:27 Pavel Roskin wrote:
> On Thu, 2008-05-08 at 11:53 -0430, Isaac M. Marcos wrote:
> > >  Try the CVS version.  Try debugging the codedump.
> >

Done, same segfault.

> As for debugging, I see you have found something already.
>
> > Good, next step?
>
> Try the version from CVS.  Describe the problem in a concise way, so
> that nobody has to go through the whole discussion in the Debian bug
> tracker.  Try using grub-probe on paths that are not on LVM (like a
> mounted floppy or a flash drive).

Neither" /" or "/boot" are in a LVM partition!!!!!!!!!

cvs version=20
# ./grub-probe -t device /
	Violaci=C3=B3n de segmento
# ./grub-probe -t device /boot
	Violaci=C3=B3n de segmento
# ./grub-probe -t device /dev/cdrom		# cd
	Violaci=C3=B3n de segmento
# ./grub-probe -t device /fd0				# floppy
	Violaci=C3=B3n de segmento
# ./grub-probe -t device dvd				# dvd
	Violaci=C3=B3n de segmento
# ./grub-probe -t device /dev/	sdg1			# USB pen drive
	Violaci=C3=B3n de segmento
# ./grub-probe help						# ?? anything
	Violaci=C3=B3n de segmento
# ./grub-probe -help
	Works
# ./grub-probe --help
	Works

system version
# grub-probe -t device /
	Violaci=C3=B3n de segmento
# grub-probe -t device /boot
	Violaci=C3=B3n de segmento
# grub-probe help						# ?? again
	Violaci=C3=B3n de segmento
# grub-probe -help
	Works ok!

Same commands tested on two other machines (one with lvm's one without)
All commands don't segfault on the system version (not cvs).

Could you make anything out of this?
Does this help in any way?

=2D-=20
Isaac M. Marcos
GPG key 0xC9045C1B
5633 ECAF 44B1 8A5D 9371 DCDA 4620 A016 C904 5C1B

The only place success comes before work is in the dictionary.
VINCE LOMBARDI


