Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMTry-0007Sy-9F
	for mharc-grub-devel@gnu.org; Thu, 02 Jul 2009 17:31:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMTrv-0007Sj-Qk
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:30:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMTrr-0007SQ-Ee
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:30:59 -0400
Received: from [199.232.76.173] (port=35830 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMTrr-0007SN-5T
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:30:55 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:64418)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MMTrq-0002DE-QQ
	for grub-devel@gnu.org; Thu, 02 Jul 2009 17:30:55 -0400
Received: by ewy4 with SMTP id 4so2460824ewy.42
	for <grub-devel@gnu.org>; Thu, 02 Jul 2009 14:30:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=f3J+H7fWaRIglrt2bKk4ScwkoT8CNsuTmWARh/bxVDg=;
	b=dWw+bAAGSF+a97KcM/QCFCcjAbW3B2SvtdIZe1vcWY15mvxcDBZOiEh7FKHRkMmAlO
	RYCBQFqXCGQzKsugwUSZ+qpFFG1zizI73Se9t5dZh2UGGwRp5F2oKaAhqxyttuFdAhFI
	6wYBWq0XKs2JxHDJmFi20ufUfHi5SmbNFu7PI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=wfIGqe24ltVbQdm1DzT1rqFHbYn1aah8CwvGQIJaZcAEe8D1WgItQnekTH7H74sYJo
	lC6A/ejy0/sHnIt2PoBXxbT54HJQ1kSOWxo1hdPaWqsvZ69lAIWl+HfBXCBsusuEj8yW
	lfJ4txXmSLn3HQ3OOtbFHSbEdxcB6vi5gJQCw=
MIME-Version: 1.0
Received: by 10.210.13.12 with SMTP id 12mr577145ebm.98.1246570253804; Thu, 02 
	Jul 2009 14:30:53 -0700 (PDT)
Date: Thu, 2 Jul 2009 23:30:53 +0200
Message-ID: <d7ead6de0907021430t59199f7fh2d24f9eee391b5a0@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Who comes to RMLL (was Re: Absence notice)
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
X-List-Received-Date: Thu, 02 Jul 2009 21:31:00 -0000

Does anyone else from this list comes to RMLL?

On Thu, Jul 2, 2009 at 11:02 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> Hello. Tomorrow I go on my travel to France (RMLL) and won't be active
> till 14 July. I'll stay in contact but will not be able to review
> patches. I know that it doesn't change my status a lot right now -
> last week was pretty busy too. When I come back I'll catch up with the
> progress. If someone needs any of my patches in the trunk feel free to
> commit.
> Could someone review nested partition patch? It changes sufficiently a
> lot to need a peer review and I need for clear network naming support
> (I plan to use a syntax like (ftp,192.168.1.1,21,user,pass)/grub.cfg )
> @Pavel: thank you very much for being so active and pushing project
> forward.Keep up with the good work
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


