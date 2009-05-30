Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQ6a-0000ho-1Z
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:04:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQ6Y-0000gl-Fk
	for grub-devel@gnu.org; Sat, 30 May 2009 11:04:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQ6T-0000cg-Vb
	for grub-devel@gnu.org; Sat, 30 May 2009 11:04:14 -0400
Received: from [199.232.76.173] (port=39148 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQ6T-0000ca-OL
	for grub-devel@gnu.org; Sat, 30 May 2009 11:04:09 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:55172)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQ6T-0001pd-8s
	for grub-devel@gnu.org; Sat, 30 May 2009 11:04:09 -0400
Received: by bwz5 with SMTP id 5so7312551bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:04:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=q6rPHcweFX2s8jd1iRVOhrJ4fGiCu19XcaZIzAyYNuo=;
	b=S5lRw6rTcM0rtgmz80SiZBcD6PD3ZaumMudAKMVSdahNPCPq/h7j6PAgXk81GYShG5
	kR5emIr/goki6lJeT+OpWoIXC6WILcrKGUfSF8rV5onb3N7sTOQiYwxFMsXYtZXNy1C0
	BnjC1GEs85KJg4KcqcBHThM8Zt84HJgU4kpmY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZwZrReHpQQDxCZxbzugA8DFQp8SLQEdTDP1qzozT5kBmHxfxXXmulXSLgnzqBiHUTX
	+trYkAutXQTixeVA2qVnnUJVoat75HDp/iLYyC4+bYsCKiGLW4uvKtn/Ap1SbSUqv9gT
	OHL76SUaVwSL6IkdwU1kbtSLkMv3e4zWnIKiY=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr3586631bko.209.1243695848378; 
	Sat, 30 May 2009 08:04:08 -0700 (PDT)
In-Reply-To: <d7ead6de0905300752r5818fd6eoc25a2b019bbb09d3@mail.gmail.com>
References: <d7ead6de0905300752r5818fd6eoc25a2b019bbb09d3@mail.gmail.com>
Date: Sat, 30 May 2009 17:04:08 +0200
Message-ID: <d7ead6de0905300804i5b51d76cl6e004031d3fe7a37@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 9/18] support small mcmodel when compiling 64-bit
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
X-List-Received-Date: Sat, 30 May 2009 15:04:14 -0000

On Sat, May 30, 2009 at 4:52 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This patch allows 64-bit grub2 to be compiled on older cc/gcc although
> with limitation that it can't access memory beyond 4-GiB
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


