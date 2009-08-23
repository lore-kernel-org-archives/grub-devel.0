Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAyB-00051G-62
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:10:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAy9-0004yl-0e
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:10:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAy8-0004xt-DW
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:10:40 -0400
Received: from [199.232.76.173] (port=51070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAy8-0004xd-5k
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:10:40 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:41688)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfAy7-0007m6-PY
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:10:39 -0400
Received: by ey-out-1920.google.com with SMTP id 5so494522eyb.24
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 04:10:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cgfBV/FMs4ecXzorMlHH+RAgAr8nL1ZPIIZ1/wHPlvM=;
	b=jqIVfk+7L+hNsmmqOwfPu2xUpcGdphJtMxMuO+fyHeixKMYgUr17yz+MG4XxNXtuN8
	+1a8lAa7jIFnkF7Pu8rN1yX59MiuZTnHj00pQ58Sfy2ipkRz+als35wGnZ2U1T+m+0jB
	zPP6TGK4MdI73wytDFqWLsVRFRHxxYMBrQc2g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=P3gvDaM2dSnnCk9hqxMgP/kyGt+29Ech6RPS5iKrMnBGebdpTnoZBxcbY8gNkDKec5
	nHaVxZWsXha1oQvVXlQvbG5JkR6Aw+BVAMikHGUstOjTSE/CHGLhebFg4lOaZC5bY/3+
	jbGI24tsX5zfChkYq2h0fWtYKfzK/VkGpf4Hc=
MIME-Version: 1.0
Received: by 10.211.199.19 with SMTP id b19mr3693915ebq.92.1251025839228; Sun, 
	23 Aug 2009 04:10:39 -0700 (PDT)
In-Reply-To: <20090823110007.GK4130@thorin>
References: <A0F6CD8D-6607-43E6-8299-4F7B8045F47A@zetam.org>
	<ca0f59980908080744v688846e4sa81881ec7cded995@mail.gmail.com>
	<20090810114103.GG9344@thorin>
	<d7ead6de0908221100r6d51bf63pff37697b5763c5e4@mail.gmail.com>
	<20090823110007.GK4130@thorin>
Date: Sun, 23 Aug 2009 13:10:39 +0200
Message-ID: <d7ead6de0908230410j4060d51dj2845be8d933d2050@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Report: compil error on OSX for target=i386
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
X-List-Received-Date: Sun, 23 Aug 2009 11:10:41 -0000

>> What about following compromise:
>> [...]
>
> I'm not sure what's the problem here. =A0AFAIK inline assembly had this s=
yntax
> with GCC 4.0 already. =A0Did Apple cripple it in their version of GCC ?
Yes. They don't allow usage of %ebx/%rbx in constraints and clobbered regis=
ters
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


