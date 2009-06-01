Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB8yq-0002IA-Lr
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:59:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB8yn-0002Hh-OU
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:59:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB8yi-0002Gi-0N
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:59:12 -0400
Received: from [199.232.76.173] (port=56165 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB8yh-0002Ga-Lw
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:59:07 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:58609)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MB8yh-0003sc-1k
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:59:07 -0400
Received: by bwz5 with SMTP id 5so8348681bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 07:59:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wDrrraapzlxt7BYY9uJ0A1grNYyymNMPX8tSy0882lg=;
	b=Vp0Wx4FGoGU8NgDWnorMlBZtEVxTBhifteSxPEkg1hmu45p1dJEgNs6jpqfdgh8T6l
	5Caw0cb/2riIkUy4fQlwggXQX+D0RX2E3ZeRDwAiw5rreqIEYajDXllVC1F9srVhBAgm
	igXpFJ9zP+xcXdt3iwIqGbIXQEmXdcGIBluOQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=KC1zAbt9AdKjr0JhPLdGQ5Ilwe+HO0UpgLa14rkksqkXC9CZuFLwFUglDxCvWJvq2n
	5eYuZUnSlF4XZh+mld03AeTdGZBzO1IzgtEPLw2ohQlFmwlmj1zXz8msHIOAdTCN3M+D
	6oDKg9ZpbIIDcmzzpUcBUg/KDfiYrMkEV9Lr0=
MIME-Version: 1.0
Received: by 10.204.120.193 with SMTP id e1mr5801327bkr.147.1243868346062; 
	Mon, 01 Jun 2009 07:59:06 -0700 (PDT)
In-Reply-To: <200906011650.42413.michael@gorven.za.net>
References: <1243863443.11160.10.camel@mj>
	<d7ead6de0906010722r77ccc56fw9931ccc6e234fbba@mail.gmail.com>
	<200906011650.42413.michael@gorven.za.net>
Date: Mon, 1 Jun 2009 16:59:05 +0200
Message-ID: <d7ead6de0906010759o254ca14fu5b3c1678f7cf1748@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 14:59:14 -0000

On Mon, Jun 1, 2009 at 4:50 PM, Michael Gorven <michael@gorven.za.net> wrote:
> On Monday 01 June 2009 16:22:12 Vladimir 'phcoder' Serbinenko wrote:
>> I say we should go for git. It would safeguard us from possible future
>> problems with savannah as we can easily switch between different git
>> mirrors. Additionally the main argument not to switch to git was that
>> it doesn't give much benefit considering the effort. Now when it's
>> more effort to have a complete svn rather than git I think git is
>> better solution
>
> I've found Bazaar the nicest to work with out of the major DVCSs. I also think
> that it has the lowest learning curve from Subversion (e.g. bound branches
> basically behave like SVN checkouts).
git has advantage of being supported on savannah
>
> Michael
>
> --
> http://michael.gorven.za.net
> PGP Key ID 6612FE85
> S/MIME Key ID AAF09E0E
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


