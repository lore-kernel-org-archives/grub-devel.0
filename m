Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NkT8b-0001FE-Ca
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2010 21:07:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NkT8Z-0001EL-L3
	for grub-devel@gnu.org; Wed, 24 Feb 2010 21:07:35 -0500
Received: from [140.186.70.92] (port=43488 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NkT8Y-0001E5-S5
	for grub-devel@gnu.org; Wed, 24 Feb 2010 21:07:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NkT8Y-0001f8-7b
	for grub-devel@gnu.org; Wed, 24 Feb 2010 21:07:34 -0500
Received: from fg-out-1718.google.com ([72.14.220.156]:63101)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NkT8X-0001ez-Vr
	for grub-devel@gnu.org; Wed, 24 Feb 2010 21:07:34 -0500
Received: by fg-out-1718.google.com with SMTP id e21so10738fga.12
	for <grub-devel@gnu.org>; Wed, 24 Feb 2010 18:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=hx6YqVZsai0MHjKa3sdxbxFAmAvPAs4RmhbVtP76F0g=;
	b=HzvcS6TIaYjOHyS3SKr4diYCCoJ8Mlbd1Jg+YGAXgrznEfpWYqdr21PuAd5d5YxaH/
	uJ0pp4WnYqlFrRXnuMSIoync881dZxwXniUk3ZYAv+2r8c0eNomD3rBuFqC9O/AwvZKh
	ndVG0B94602EYlnFWmh9kjJofuxMAJKVFNCkc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=W+GNABbIBrdsDZxDlTY+ry5cdbQfyDbNksBNrRRIuEH6Aa8R2dzG1A/MiuqrcTSaPl
	7575QnxD7e/fPdskLZu7bdzkN3vWAzkjQC3eeyJxRwIgt43+zNNvHc+viOMkT6nDIKru
	+X/nbuVjAdKCLr54DAOppwq0HNVj6pdfL3guY=
MIME-Version: 1.0
Received: by 10.239.186.1 with SMTP id e1mr47715hbh.169.1267063652575; Wed, 24 
	Feb 2010 18:07:32 -0800 (PST)
In-Reply-To: <b2ac5deb1002240102q33e46875mcbb2c15408403cc9@mail.gmail.com>
References: <b2ac5deb1002232257h6b1094b3id4ea125df725e0eb@mail.gmail.com>
	<2e59e6971002232330i3e3813cey85201cc82998751c@mail.gmail.com>
	<b2ac5deb1002240102q33e46875mcbb2c15408403cc9@mail.gmail.com>
Date: Wed, 24 Feb 2010 20:07:32 -0600
Message-ID: <2e59e6971002241807t7439b999r1d0cd7d3ec0ea765@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Help regarding booting application processor
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Feb 2010 02:07:35 -0000

> Ok, I will think in this direction. I just wanted to verify whether
> the code in the trampoline.S is correct or not.

Well, I'm not qualified to review your trampoline, I read x86
assembler but I'm not familiar with the details of the boot sequence.
I think you're in the right place to find someone who is, though.


