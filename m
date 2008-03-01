Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JVVXz-0003IW-EQ
	for mharc-grub-devel@gnu.org; Sat, 01 Mar 2008 12:30:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JVVXx-0003IG-6K
	for grub-devel@gnu.org; Sat, 01 Mar 2008 12:30:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JVVXw-0003I3-3j
	for grub-devel@gnu.org; Sat, 01 Mar 2008 12:30:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JVVXv-0003I0-UR
	for grub-devel@gnu.org; Sat, 01 Mar 2008 12:30:51 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JVVXv-0002gC-Lz
	for grub-devel@gnu.org; Sat, 01 Mar 2008 12:30:51 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id CA7903D930
	for <grub-devel@gnu.org>; Sat,  1 Mar 2008 18:39:21 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 1 Mar 2008 18:30:43 +0100
User-Agent: KMail/1.9.4
References: <20080217115240.GB8497@boeglin.org>
	<200802220924.24766.okuji@enbug.org>
	<20080229125240.GA13522@boeglin.org>
In-Reply-To: <20080229125240.GA13522@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200803011830.44030.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] fix GRUB_TICKS_PER_SECOND in include/grub/efi/time.h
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
X-List-Received-Date: Sat, 01 Mar 2008 17:30:53 -0000

On Friday 29 February 2008 13:52, Alexandre Boeglin wrote:
> Le ven 22 f=E9v 2008 =E0 09:24:23 +0100, Yoshinori K. Okuji a =E9crit :
> > > Then, I think the problem is the same, as the current grub_get_rtc
> > > returns a number of milliseconds. So, shouldn'it be 60 * 60 * 1000 ?
> >
> > No. Why do you think it returns milliseconds?
>
> Ah, it does not exactly "return" milliseconds, sorry. But currently it
> seems GRUB_TICKS_PER_SECOND "overflows" a value in milliseconds, so I thi=
nk
> it should use milliseconds and not seconds as its "base".

I am sorry, but I don't understand. What problem do you really see?

Okuji


