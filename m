Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MFCPj-0004sP-50
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2009 15:27:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MFCPg-0004rx-QP
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:27:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MFCPc-0004r9-1u
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:27:44 -0400
Received: from [199.232.76.173] (port=37939 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MFCPb-0004r1-PG
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:27:39 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:51433)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MFCPb-0006aM-5Y
	for grub-devel@gnu.org; Fri, 12 Jun 2009 15:27:39 -0400
Received: by fxm17 with SMTP id 17so3538936fxm.42
	for <grub-devel@gnu.org>; Fri, 12 Jun 2009 12:27:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=0CYowueVxqtGqpFcCZLORtGl6QgdCB0vOtb4hcg5Ugs=;
	b=u6S76OPT7SndTbhgvHNj35xaVn52qRQXy8WT6lieSlSkeKKiV2gUaSqY3fpAK7HWSr
	akPpRlwEaNQAPw294w+w9la/puSzB4KcdLPgEsTp02zqhhnYcAkJ2ZtYLWcI+Z8jTrvN
	FlwyLUa76ACBoK2FEfu1PME29MflaG6tiGmNE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=tHJK2vGX2+t+vN5bB4PpX++Vkv5z1sQg8ENBGv5DosvyijrYz32xe1T7pewpqRYdtq
	nSviR6KbwG4s9pefkAYfYAteo1Qldlh7MD6VsRJZmXfU2qLkyXhROrv8z1d9pI+x+agM
	H9W7/j04wA178BI50TK2820kOP3oKKcv07lOU=
MIME-Version: 1.0
Received: by 10.204.31.101 with SMTP id x37mr3990741bkc.4.1244834858127; Fri, 
	12 Jun 2009 12:27:38 -0700 (PDT)
In-Reply-To: <242141.20796.qm@web90302.mail.mud.yahoo.com>
References: <242141.20796.qm@web90302.mail.mud.yahoo.com>
Date: Fri, 12 Jun 2009 21:27:38 +0200
Message-ID: <d7ead6de0906121227u1ddfd7deldb5b44480c1b8e51@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Require information in Grub-0.97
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
X-List-Received-Date: Fri, 12 Jun 2009 19:27:45 -0000

Hello

On Fri, Jun 12, 2009 at 9:06 PM, sky knight<sky_knight02@yahoo.com> wrote:
> Hi guys,
>
> Can any one tell me what is the file name for displaying three lines before
> kernel loads.
>
> The two lines out of three are 'kernel /vmliuz' & 'initrd /initrd' which is
> from the menu.lst and the third like is 'boot'.
>
This channel is exclusively for GRUB 2. GRUB-legacy has been deprecated.
> I want to delete these lines as my work is to suppress outputs.
>
Hiding output is not a good thing. It doesn't make boot any longer but
greatly helps to diagnose a problem if any arises. If you distribute
any version with reduced output please change e-mail for bug reporting
to your own and inform that we shouldn't be disturbed with bugs in
your version
>
> Thanks for your time.
>
> Alagunambi Welkin.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


