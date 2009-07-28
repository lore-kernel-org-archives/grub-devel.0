Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVuKz-0003Ag-B0
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:35:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVuKx-0003A0-TZ
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:35:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVuKt-00038d-At
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:35:55 -0400
Received: from [199.232.76.173] (port=35878 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVuKs-00038U-Vl
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:35:51 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:50832)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVuKs-0003Pm-Ic
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:35:50 -0400
Received: by fxm17 with SMTP id 17so433547fxm.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 14:35:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9EIVlN2yeEX2anM5zv3JqIn6/NxzTo/UxmwAqiHqrbE=;
	b=dQoJbDlzk6tc1IBus57SgvWG7YtGRNRX+WqULBA0VUySV2SaxFS3TkO3Z4AOdNAjSP
	kn9+EFUNl0sVViCVJBt5qXRpNpmA1KYe8O7FLOTDwmOhoR20zqyqFUV/m/pmaL8zS3pV
	kTuSl9xbPQ5cS9D1PVxXqN65cpBSb7cD7Qp6s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SttQOAPqXfuLS+EOGelnAfTxQ6xQWhAxJ4F/p9CWbNjyj1GwLXwuFKd9BmODAIM5Mm
	bWIUpGgnIMOelqbf6uXhXuI3V/azOPMd3tKWvYcJ1OdZYEMQXM+rsGkbtrl+eQO2qyNA
	6oIM8+r1dGmtz8cNuepoaIdFHfwWcJjcf7Q6E=
MIME-Version: 1.0
Received: by 10.204.56.4 with SMTP id w4mr4759293bkg.25.1248816948968; Tue, 28 
	Jul 2009 14:35:48 -0700 (PDT)
In-Reply-To: <a5d587fb0907281429pcc341e0t3baf6ef07809837e@mail.gmail.com>
References: <a5d587fb0907241233o770643e5wf1244907aa5ae703@mail.gmail.com>
	<20090725164216.GO12326@thorin>
	<a5d587fb0907251303n2cd8b23cye5cd1408b6868cf9@mail.gmail.com>
	<20090728175758.GF32726@thorin>
	<a5d587fb0907281429pcc341e0t3baf6ef07809837e@mail.gmail.com>
Date: Tue, 28 Jul 2009 23:35:48 +0200
Message-ID: <d7ead6de0907281435u6d33fac7m8d6cc0e536371376@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Rotated menu on EFI?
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
X-List-Received-Date: Tue, 28 Jul 2009 21:35:56 -0000

>
> I am thinking about the rotation which is required to turn a landscape
> monitor into a portrait one which is commonly used.
>
> It is technically possible to arbitrarily rotate the picture but then
> you would need support for arbitrary screen shapes (shapes other than
> rectangles parallel with the axis) which is quite pointless for grub.
>
> On second thought adding general rotation would be probably simpler
> than changing gfxterm to do the rotation by itself. It gives much
> better code separation and manageability.
>
Adding rotation to arbitrary angle would require implementing of sines
and cosines. And this risks to be terribly slow. Additionally few gfx
drivers support such rotation. I really see no reason for such
headache for us either. To make long story short rotation to arbitrary
angle is a NO WAY as far as I'm concerned
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


