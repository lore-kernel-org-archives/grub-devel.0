Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfees-0001s8-5Q
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 14:52:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfeep-0001nM-Mu
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:52:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfeel-0001bi-2B
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:52:43 -0400
Received: from [199.232.76.173] (port=56151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfeek-0001bJ-SF
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:52:38 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:60926)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mfeek-0003Ks-6I
	for grub-devel@gnu.org; Mon, 24 Aug 2009 14:52:38 -0400
Received: by bwz22 with SMTP id 22so2155169bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 11:52:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dkeGhC2yS3GLaoflo2I0D70+6Wt1LFeLGEZ5Xb5VGko=;
	b=FrKeIrLo21pIHioQ9zXNzru8JNzQXQuywgpnX/5N1qL7cywzN6dmmgTZzNB6eFWjH6
	H+nIHZcC/2uc2KV9O7dgVsAkygj/w117p9GQXF9unKat9JylAaGcQqnhFoKF3G8F88oT
	ljw6CVAiJO6tyv3FhxoBX5d2kTPETgwpEtlvM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qjlBGIeRQbITMqT0hp0kLhwXGZ4x099LZ9jWdOTqAb8m6lvfTFrVMezDHMpeqIdO+F
	exu2ToZfg0NKOed9v2w6JFxWGkCylXPS2T2n3R7OTNpByzX3pV9bV/foqZ8/5NbRKfBP
	dlyQwZpGARytzL1g8fgRfn64uHUlSO7AzDVqg=
MIME-Version: 1.0
Received: by 10.204.34.201 with SMTP id m9mr241632bkd.77.1251139956814; Mon, 
	24 Aug 2009 11:52:36 -0700 (PDT)
In-Reply-To: <4A92DE2B.9030604@isaac.cedarswampstudios.org>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
	<20090823103905.GE4130@thorin>
	<d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
	<d7ead6de0908240505k22cc7d86r93e303bb6992b213@mail.gmail.com>
	<4A92DE2B.9030604@isaac.cedarswampstudios.org>
Date: Mon, 24 Aug 2009 20:52:36 +0200
Message-ID: <d7ead6de0908241152s4d604cc1k545c57f67b79a9bb@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Mon, 24 Aug 2009 18:52:43 -0000

> If we have any, then it doesn't fall within the Debian Free
> Software Guidelines and Debian et al. will be annoyed and not distribute it
> as much.
Actually this doesn't matter. GRUB is GNU project and invariant
sections and cover texts are completely ok. Additionally it's a coder
manual so it's not necessary that Debian distributes it at all. It
gives no advantage to end user and kernel developpers always will be
able to find it.



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


