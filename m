Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfLhP-0003vY-7N
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 18:38:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfLhN-0003uS-MJ
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:38:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfLhJ-0003t6-AP
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:38:05 -0400
Received: from [199.232.76.173] (port=50708 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfLhJ-0003t3-2w
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:38:01 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:41727)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfLhI-000657-Mu
	for grub-devel@gnu.org; Sun, 23 Aug 2009 18:38:00 -0400
Received: by ewy7 with SMTP id 7so1969568ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 15:37:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=ZZDI90cCO/vmzD4emPRJcD4XdNjCoONSKdzxwpL+JVg=;
	b=cm3wlaMqZ5cTZW9Z8f7C6iWpYqNwvO+IbJg3wSBtgHytmAHMQ92NdeKZAChgxvxikD
	ICR3cA1EoXBKHSNnrn167xR3fm/m69mio34zwKWEmjeduPguJtTCUa8fpXAIJqhVeD1c
	vI49pV+ug8kXRvBuFMP6vq2kFXS3KjyeO+YIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dvaqwTZL9H0lbAZWbvoDw+BKsfYJrpLGti7Jgk3brcPM6Jiw+bIiguinAJZFfpkDGz
	/Qy+kusGWOHPzW5qMfjPHatBdBe8Nu9kjJeuJ9AaJV3kXVBxS+xk1oYS5EiqvRQLP+T8
	Np2f+aVzzqVRsEs/CCCZGH0kN8N5SLum2ZeAQ=
MIME-Version: 1.0
Received: by 10.210.127.15 with SMTP id z15mr3252396ebc.35.1251067079530; Sun, 
	23 Aug 2009 15:37:59 -0700 (PDT)
In-Reply-To: <d7ead6de0908231142w639890bei3bb3cff70bc9b612@mail.gmail.com>
References: <20090818175751.GA8971@thorin> <20090823120116.GP4130@thorin>
	<d7ead6de0908231142w639890bei3bb3cff70bc9b612@mail.gmail.com>
Date: Mon, 24 Aug 2009 00:37:59 +0200
Message-ID: <d7ead6de0908231537q7e4eb3b0yb50a1d9725b93933@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pc.mod -> part_msdos.mod (etc)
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
X-List-Received-Date: Sun, 23 Aug 2009 22:38:05 -0000

On Sun, Aug 23, 2009 at 8:42 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>>> As was discussed in http://www.mail-archive.com/grub-devel@gnu.org/msg06210.html
>>> I intend to prefix all partmap modules with "part_" and rename "pc" to
>>> "part_msdos".
> This partition scheme is "PC-style" ans calling it "msdos" effectively
> means miscrediting IBM's work to Microsoft. I don't believe this to be
> correct.
>
I've done a small research and wasn't able to find where does it come
exactly from but found that PC-DOS was a rebranded MS-DOS. As I don't
want to spend a lot of time researching the origin of this partition
scheme more in details I'm fine with any name.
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


