Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJuuO-0006Gy-Vb
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 13:10:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJuuM-0006Ft-PU
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:10:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJuuK-0006F1-HV
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:10:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJuuK-0006Es-8v
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:10:04 -0500
Received: from wr-out-0506.google.com ([64.233.184.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJuuJ-0007PW-7o
	for grub-devel@gnu.org; Tue, 29 Jan 2008 13:10:04 -0500
Received: by wr-out-0506.google.com with SMTP id 58so1352668wri.10
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 10:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zBeulVcclN2r/KAuqkYtZYu3U2LdGHgZFisN/W3FMfg=;
	b=ndJidYZQOPxStueEwx4lfkz9yiJb6d51RjaP0ZkQknG/MT6eozeZqNFfpW2GuSKNse0ZX5WUZ7wj2UKID5urkmHz7DgpDbg8FEVxLaPetwjxSi6xxFAHdwcwB1bo9wXHWVb+mE5/geHXpbp0jdaCcv8OkHwXJ5MH6amh++zQA/8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=W02nKyKWZaw2flMHlsGcZoQfGSQsSCBNIRewSSzpNk4yfSJ/EFRmvchqXK+awbtoN2bh3gaP51/R61F40UsoD6P7gwLPWv9xMdr1AUOC6qGqEd7N83dRpSmgD69qt8UbpoUVoU6p+/HHG/BNXpWcCTNn/6Tnd/zDMB8SLbN21As=
Received: by 10.110.61.7 with SMTP id j7mr3075615tia.9.1201630197863;
	Tue, 29 Jan 2008 10:09:57 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 10:09:57 -0800 (PST)
Message-ID: <ca0f59980801291009t78ee5dacmd1bf325cabd06d1e@mail.gmail.com>
Date: Wed, 30 Jan 2008 02:09:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <511f47f50801291005l782e6b8flb23083afa51b050e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <511f47f50801291005l782e6b8flb23083afa51b050e@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: No entries seen in grub 2 menu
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
X-List-Received-Date: Tue, 29 Jan 2008 18:10:06 -0000

On Jan 30, 2008 2:05 AM, shirish <shirishag75@gmail.com> wrote:
> Hi all,
>    First of all Robert, thanx for answering.  I know grub2 uses
> grub2.cfg & not menu.lst but was thinking if there is some way
> whatever is in grub.cfg can be passed to menu.lst so in some way I can
> see the menu without changing the entries manually, but now it seems
> there is no way to do it unless I just am on grub 0.97
>    Now there is another thing which has been the same for the last 6
> months. There is no menu entries in grub2. I get the rectangular box &
> that's it. Just for reference here are the same 2 links :-
>
> http://pastebin.ca/877007 menu.lst (which is of grub 0.97 or grub legacy)
>
> http://pastebin.ca/877010 grub.cfg ( the newer grub uses this)
>
> Now from what little I understand when I click on the first option it
> chainloads to grub2 & tries to read grub.cfg . Now something or the
> other doesn't get it right for I'm not able to see any of the entries.
> I don't know whether it has anything to do with unifont.pff or
> something else?
>
> I know unifont has been having some problems. I reported one such
> thing about 6-7 months which hasn't moved anywhere till now.
> https://bugs.launchpad.net/ubuntu/+source/unifont/+bug/122565 .
> Subsequently I see this mail
> http://www.mail-archive.com/debian-qa-packages@lists.debian.org/msg19430.html
> & it isn't encouraging. If unifont has some issues how can we use
> other fonts? What is the *.pff extension?  This again may be a repost
> hence apologies if they are.
> --
>           Regards,
>           Shirish Agarwal
>   This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/
>
> 065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17

are you using the cvs version ? this bug should be fixed by now.

-- 
Bean


