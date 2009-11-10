Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7r7w-0005ys-TD
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 08:51:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7r7v-0005yE-7H
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:51:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7r7q-0005uW-EW
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:51:18 -0500
Received: from [199.232.76.173] (port=53005 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7r7q-0005uN-9c
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:51:14 -0500
Received: from mail-px0-f178.google.com ([209.85.216.178]:55455)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N7r7p-0007Dr-Q7
	for grub-devel@gnu.org; Tue, 10 Nov 2009 08:51:13 -0500
Received: by pxi8 with SMTP id 8so16073pxi.27
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 05:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RUAu8JZwelX5XaxiNQJ+8h0rxKGfSDxI2+pwQFnvfk8=;
	b=N67cnkJYwC0+WpQMG4ol2HdsxVO9mW+SCyxo0FtmgV+8jr2jo6FUCcYIYJiPA918xO
	V0Z/Sg2CQSkz9aNJ/LBclexKS8alcvaIJ0/S0g2Vykyor51ptpFFHy6pqC5rK0ieFQto
	YBBIjzmLNt3v1/M01DKt2a/PpF8MoNHM9oTF0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PVRl8DfYkjYhi/IgBKsLEkiv+/URNKkIVEnD+f0icWyBxqpWl9+7e3IMhKM3zmLdbM
	ozpAEAykEUf/tJUNj7Kdz1D7BFYWcChygnbSwg1NnhFuZTqRMN8+p50bcgleRyR6ALfY
	uqWSRa/wMKsPwbhX88C71IIhVvWLgI7OtqFZo=
MIME-Version: 1.0
Received: by 10.140.174.14 with SMTP id w14mr4361rve.153.1257861072803; Tue, 
	10 Nov 2009 05:51:12 -0800 (PST)
In-Reply-To: <20091109200337.GA15993@thorin>
References: <ca0f59980910282024m63c4fc14na8c2e6f19d7b1aa6@mail.gmail.com>
	<ca0f59980910290225g7dbbdea6id71b458db4b61bc2@mail.gmail.com>
	<4AE96168.8070605@gmail.com>
	<ca0f59980910290252w3767e00bm96f50cb1766038c4@mail.gmail.com>
	<ca0f59980910300507w8f92b21r5f462099c85f936@mail.gmail.com>
	<ca0f59980911010916t619f4f5agf53e55751b1bde29@mail.gmail.com>
	<ca0f59980911090755u7b60d2fft95516b8ab5a53502@mail.gmail.com>
	<20091109161653.GA5006@thorin>
	<ca0f59980911090846o246b9cc7xf77f8b97a550412a@mail.gmail.com>
	<20091109200337.GA15993@thorin>
Date: Tue, 10 Nov 2009 21:51:12 +0800
Message-ID: <ca0f59980911100551l40f551b6vf5130a620c744816@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: mingw32 compile fixes (Re: [GITGRUB] New menu interface 
	(implementation))
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 10 Nov 2009 13:51:19 -0000

On Tue, Nov 10, 2009 at 4:03 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Nov 10, 2009 at 12:46:06AM +0800, Bean wrote:
>>
>> MINGW don't have fnmatch.h, add fnmatch.h to include
>> MINGW don't define S_IROTH, S_IRGRP and u_char
>> MINGW don't have lstat, getuid and getgid.
>
> I started making some adjustments to these, and it was basically rewritte=
n. =A0I
> verified current trunk cross-compiles for mingw32. =A0The only caveat is =
I had to
> use --disable-grub-mkfont. =A0Please try it out.
>
>> BTW, my mingw version is 3.4.5 from windows host, it'd be nice if
>> someone can verify the result with newer version.
>
> I assume you mean your GCC version (mingw32 is still at 3.13). =A0Note th=
at
> we don't support building GRUB with GCC < 4.1.3 anymore.

Hi,

I merge with r1818 and it can compile without error now.

--=20
Bean

My repository: https://launchpad.net/burg
Document: https://help.ubuntu.com/community/Burg


