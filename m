Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTtDQ-000158-1M
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTtDN-00014e-Qi
	for grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTtDI-00012I-8s
	for grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:44 -0400
Received: from [199.232.76.173] (port=49269 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTtDI-00012F-3y
	for grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:40 -0400
Received: from mx20.gnu.org ([199.232.41.8]:24659)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MTtDH-00005G-K2
	for grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:39 -0400
Received: from mail-fx0-f209.google.com ([209.85.220.209])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTtDG-0006p6-L7
	for grub-devel@gnu.org; Thu, 23 Jul 2009 03:59:38 -0400
Received: by fxm5 with SMTP id 5so84134fxm.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 00:59:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=MrU+WiZPUkKxMRWt57mbRB1DwEDq9Gnc1hrq9F2AbW0=;
	b=pTt4mMDiuzw8GaB9NRAskxp89x67bqMPPnHLGiDpvopXAkZ0drJRahM2ICeSDTmKdr
	wuWDHfzouLgWhkL0OB9AK3H32fpnpurL33WqTC1qaLtmzHezTRkdb/AkdeneOWhDLpjw
	2MyMH2LYkDyx3D8blK3N3cTGboGokgh+Xhm6U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=swjH7jbYLowgIJxpWaW2FY5suCEva66CpPUU14LqyCQWXJD1yu5NrnLkJaLcGt/z7R
	6gf0o7Cr+FdPWVmfDPP2fxx2s5ZxlNl3exVwN+Y0vfiszF0IvtQUinKpZqy/XkJDDGgt
	/oVaZ9UlNvZSl3hWfaWurTkFe+v6xtuyjJb5k=
MIME-Version: 1.0
Received: by 10.204.114.140 with SMTP id e12mr1825351bkq.68.1248335977634; 
	Thu, 23 Jul 2009 00:59:37 -0700 (PDT)
In-Reply-To: <1248307475.2369.5.camel@ct>
References: <d013d84b0907221500h690d263g4cd1b9949c53c4b8@mail.gmail.com>
	<d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
	<d7ead6de0907221518p7a735eb1kd9f44ab694e8f58c@mail.gmail.com>
	<1248307475.2369.5.camel@ct>
Date: Thu, 23 Jul 2009 09:59:37 +0200
Message-ID: <d7ead6de0907230059v47809ebel6f14777987eff29a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Thu, 23 Jul 2009 07:59:46 -0000

On Thu, Jul 23, 2009 at 2:04 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-23 at 00:18 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
>> There is strictly no need to do this restructuration. The real bug is
>> different fix would be setting dev->disk->partition to 0 before
>> calling grub_disk_read and restoring it afterwards. This part of code
>> is changed anyway with my nested partition patch and I was hoping it
>> could be applied quickly. Could you test nestpart branch of my
>> repository?
>
> I'm not comfortable to approve a 60k long patch that reorganizes the
> code and fixed numerous bugs in the same time. =A0I'm sure bugs can be
> fixed separately.
>
It fixed bugs because it replaced some parts of code with new
constructions. So basically wht you ask is to do some work and then
abandon, it additionally spending time rediffing patches. Similar
thing happens when you ask to split patches but then all split go in
without any discussion. Sorry, but this is just useless work
> --
> Regards,
> Pavel Roskin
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


