Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUmzg-00053f-1A
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 15:33:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUmze-00053G-7m
	for grub-devel@gnu.org; Sat, 25 Jul 2009 15:33:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUmzY-0004wA-7N
	for grub-devel@gnu.org; Sat, 25 Jul 2009 15:33:16 -0400
Received: from [199.232.76.173] (port=44366 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUmzY-0004w2-3l
	for grub-devel@gnu.org; Sat, 25 Jul 2009 15:33:12 -0400
Received: from rv-out-0708.google.com ([209.85.198.248]:49376)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MUmzX-0007PG-Oi
	for grub-devel@gnu.org; Sat, 25 Jul 2009 15:33:11 -0400
Received: by rv-out-0708.google.com with SMTP id f25so963668rvb.6
	for <grub-devel@gnu.org>; Sat, 25 Jul 2009 12:33:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=KPYpjeXjt55lgBruEuaP+1P+b0SsGyQKmIFQlHaSRyk=;
	b=yGgPltrh8/lQk9aJqZ+XXr0m3kh783P1Mnkh6LmAgPhK2Si3zpOlIJDpx/oxDHu3yv
	50yYMUHRc/S6wAHs4r50C1Ibp3WNoewQH6LpkTgv4yirxDCvR3jLEqiluHHcWIKsU+a9
	J/JegD4J4tdRgAyLuoCwfQAktD5tdHDQvhLqU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QCO5liN7QfuZc62fRUzdCLKo4tDZxMz9K1OiQz+F4uQRcQTUyGavPVY/zr9CEtMEAL
	+bSKP2ecuO8WkfGnCQIU5BtgMluXG0qa+jmjpvyaWTDu+LYGuJUZ+aCp5ZMTgveL/VBL
	TiqTe6IgL0rcS2NqgAY57pF71fOffdQVxQ+1E=
MIME-Version: 1.0
Received: by 10.140.178.8 with SMTP id a8mr2976866rvf.161.1248550390421; Sat, 
	25 Jul 2009 12:33:10 -0700 (PDT)
In-Reply-To: <ca0f59980907220752g57cd049di5eb26162737c0d19@mail.gmail.com>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<4A627C5A.5070700@isaac.cedarswampstudios.org>
	<ca0f59980907190303k456202efu106d145b4d1e82ba@mail.gmail.com>
	<ca0f59980907211355q2871e506ke3478a8c18eef6d1@mail.gmail.com>
	<ca0f59980907220412r49f42c18s61cd238ec80188f5@mail.gmail.com>
	<1248263254.10302.11.camel@accesodirecto.casa>
	<ca0f59980907220634h22e653d1g6dd5cb662aaf0a00@mail.gmail.com>
	<1248270128.10302.14.camel@accesodirecto.casa>
	<ca0f59980907220752g57cd049di5eb26162737c0d19@mail.gmail.com>
Date: Sun, 26 Jul 2009 03:33:10 +0800
Message-ID: <ca0f59980907251233w7e69551doad36f3911f3fed3e@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New object format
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
X-List-Received-Date: Sat, 25 Jul 2009 19:33:18 -0000

Hi,

Update:

New tool grub-mkrawimage, used to generate img file from object files
directly, no need for ld and objcopy anymore. It inject the
grub_bss_start and grub_bss_end symbol, so no need to check for them
in configure.ac.

Remove the memcpy alias in kern/misc.c, instead, it map memcpy to
grub_memmove when generating the module file.

-- 
Bean


