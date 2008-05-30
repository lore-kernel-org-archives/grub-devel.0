Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K24lk-0004N5-A6
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 09:35:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K24li-0004LS-Gi
	for grub-devel@gnu.org; Fri, 30 May 2008 09:35:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K24lg-0004Ja-MQ
	for grub-devel@gnu.org; Fri, 30 May 2008 09:35:41 -0400
Received: from [199.232.76.173] (port=60178 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K24lg-0004JW-Ef
	for grub-devel@gnu.org; Fri, 30 May 2008 09:35:40 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:14316)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K24lf-0005VR-UP
	for grub-devel@gnu.org; Fri, 30 May 2008 09:35:40 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3721484tia.10
	for <grub-devel@gnu.org>; Fri, 30 May 2008 06:35:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=4Wgc79/wrBiEL8XBrCqlT6R9ZvdfVDfH4DM/NF16dok=;
	b=IMyjPkH26VKjX5dmtJ5zDMseKtqUfVL0KuOubVle11UajQ2/P/DzvuZf0rD+mDtpAKQsMRCWYked42t2TK0CxZtqRDuVliCu6+/NGu8c989Qyz6KhrnKGoCpF2ozUpgQefhpP46r/POgfxPKuhEMVj7xAhRP3006Z1MvxQCfSZI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GSvF2GULJBm0+1Y10YxBTZN10BNsBvB6FwejNnkVjxJJfqeFRqkjagQbizZlMHXbU4WMhSSooBF7G22qoVtokKkbN3ckYIm+5AZ/N7FmeBDh2UuDI1KsKc2PASPV55iMl/GsbaHR8wJCrmHHfklmIG51ofGgySG6tYKY9tEn1f4=
Received: by 10.110.16.13 with SMTP id 13mr733062tip.24.1212154538497;
	Fri, 30 May 2008 06:35:38 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 30 May 2008 06:35:38 -0700 (PDT)
Message-ID: <ca0f59980805300635v7879d996ycb679b71ae377df6@mail.gmail.com>
Date: Fri, 30 May 2008 21:35:38 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080530132936.GC962@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980805200322q7415b242mf4f3fd6ba4cc3401@mail.gmail.com>
	<20080528135402.GE26495@thorin>
	<ca0f59980805280753q5f51ce75h88899815958620c9@mail.gmail.com>
	<20080529095812.GA28156@thorin>
	<ca0f59980805290346v40ba9e26vf29ace2ec88462c@mail.gmail.com>
	<57693.195.113.21.148.1212062759.squirrel@drak.ucw.cz>
	<20080530132936.GC962@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Scan root device dynamically at startup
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
X-List-Received-Date: Fri, 30 May 2008 13:35:43 -0000

On Fri, May 30, 2008 at 9:29 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, May 29, 2008 at 02:05:59PM +0200, Tom=E1=9A Ebenlendr wrote:
>>
>> Every FAT has serial number, generated when first formating of partition=
,
>> it is only 4 bytes, so it is not as unique as UUID but it suffices.
>>
>> Other filesystems often have similar identifiers.
>
> Now that we have a framework for filesystem UUIDs, it should be simple to
> support FAT serial numbers like it is done in the ext2 driver.
>
> If you're familiar with FAT, would you like to help us on this?

Well, the FAT signature is the unsigned long value after the extended
boot signature 0x29, I can add it later.

--=20
Bean


