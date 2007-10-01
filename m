Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcPr6-0003WE-9t
	for mharc-grub-devel@gnu.org; Mon, 01 Oct 2007 14:18:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcPr3-0003W7-S5
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:18:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcPr2-0003Vr-7X
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:18:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcPr1-0003Vo-VS
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:18:52 -0400
Received: from wa-out-1112.google.com ([209.85.146.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IcPr1-0000hi-Pl
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:18:51 -0400
Received: by wa-out-1112.google.com with SMTP id k34so4779854wah
	for <grub-devel@gnu.org>; Mon, 01 Oct 2007 11:18:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SW9LBWczQ31HvSAODHvvheb5wLcVtYQgccdNVPdKHHo=;
	b=WuaUCijXsA94/lB2aPctNuD4U2XLqP8zQGphw2ufxTX3U1kOsvn3TlHY8fspyxtVyUkx0XNyxnriKbd0dDd/vtwsylJlvMal5CSqZuagHlQi67hzfvRkDWXYjv8y2bGoQGFh7gNIJ6mxP5ZGJquDGmNfsGhl36wX1AyWwF3ENKE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tTSl1KUpiAb/kKFMA+SWUOFNF+hSqgFoRk3WzFxi1Iqh61+mnTP0omAoVXEtNz5zYeneq0IHbTRdzVfq4fqk9CuiovVKQ991QS+YsGa5YVJGwvWD0T3Yq5QbLb3eJ5cIp+lSezVMQAEqo/e5EFOzflVYIrtkL3vF761athFkGuI=
Received: by 10.114.94.1 with SMTP id r1mr3377687wab.1191262729704;
	Mon, 01 Oct 2007 11:18:49 -0700 (PDT)
Received: by 10.114.126.17 with HTTP; Mon, 1 Oct 2007 11:18:49 -0700 (PDT)
Message-ID: <8a2a06bb0710011118u2fdfacfbn212560fafe707891@mail.gmail.com>
Date: Mon, 1 Oct 2007 20:18:49 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070930201035.GA12468@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070727103310.GA1539@powerlinux.fr>
	<20070729193011.GA7033@aragorn> <20070730201138.GA27359@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
	<fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
	<20070731194232.GA19385@aragorn>
	<fb412d760708011034l26550f33t1486179d6644b147@mail.gmail.com>
	<20070801182716.GA12782@aragorn> <20070930201035.GA12468@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix memory management on efika/pegasos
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
X-List-Received-Date: Mon, 01 Oct 2007 18:18:54 -0000

Hell[o]

> Finally, I think I got this right now.  My efika boots and all the other
> setups should be happy as well.  Please, review/test this and report.

Tested on ODW && Efika, works fine in both cases.

-- 
--- Marcin 'Morgoth' Kurek ---


