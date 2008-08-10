Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KS8oU-0005tH-52
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 07:10:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KS8oR-0005p7-IB
	for grub-devel@gnu.org; Sun, 10 Aug 2008 07:10:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KS8oQ-0005m5-7C
	for grub-devel@gnu.org; Sun, 10 Aug 2008 07:10:14 -0400
Received: from [199.232.76.173] (port=59040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KS8oP-0005lS-SE
	for grub-devel@gnu.org; Sun, 10 Aug 2008 07:10:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:45023)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KS8oP-0006af-PG
	for grub-devel@gnu.org; Sun, 10 Aug 2008 07:10:14 -0400
Received: by ti-out-0910.google.com with SMTP id u5so776446tia.10
	for <grub-devel@gnu.org>; Sun, 10 Aug 2008 04:10:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=aOhFIunkKd6xLLW/d9F/4E0j0AihMUFTNQHX2D0nOaM=;
	b=cjM98pFH8PWQIQsErmSENeInTk12C468s0xfOoW4AoW5RPFzNIHEc0M7OKRR+xq1hO
	ovRCb51kdmcl0tN6gGeOXYurunt7bIP/oIySY86/fHiy8yy4h8z4gheBBU+dBOgLD52I
	A7pQdVZ23uf/UUpMGGAFg45IUsHg/Qb2lWPvw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=mfx1p1e0BO8jTMhQjOjoPSkI3klyS6IGf5dsHYCZg3NgCUTfY8qu3hQ7bZJRHv3E1t
	GDKgH63fNfRuQ8Xb6HTPkQp+ELPWHhrJ/6IuGOGiphq4HEZP7VGL2Snjm6O0jL72OOf0
	QgpwQ+V1BnjQbNDpfm5/Qh4as1iqy8o2wJu0w=
Received: by 10.110.57.6 with SMTP id f6mr8082588tia.35.1218366611336;
	Sun, 10 Aug 2008 04:10:11 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 10 Aug 2008 04:10:11 -0700 (PDT)
Message-ID: <ca0f59980808100410s1f963ab3kb96300fcd9e88a04@mail.gmail.com>
Date: Sun, 10 Aug 2008 19:10:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080810093257.GA19930@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080806195736.GA30755@thorin> <20080807102150.GB23424@thorin>
	<ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>
	<ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>
	<20080807111714.2b1f36e9@gibibit.com> <20080807191230.GB4413@thorin>
	<ca0f59980808082134r786fe72fqef7a508fa7f5860a@mail.gmail.com>
	<489D7D7D.7080801@isaac.cedarswampstudios.org>
	<ca0f59980808090437j2c00c2d1v2f41402d425f569a@mail.gmail.com>
	<20080810093257.GA19930@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Sun, 10 Aug 2008 11:10:16 -0000

On Sun, Aug 10, 2008 at 5:32 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Aug 09, 2008 at 07:37:02PM +0800, Bean wrote:
>>
>> Hi,
>>
>> The efi time service have time zone info, but pc cmos don't, although
>> we can assume it's 0. But since pc is the platform for most user, I
>> guess it's not very useful.
>
> It wouldn't be hard to make update-grub gather time zone information from the
> host system and put it in a variable in grub.cfg, or something like that.

Hi,

Oh right, but the handling of timezone is not trivial, especially when
it across date boundary. Perhaps we just ignore it for now.

-- 
Bean


