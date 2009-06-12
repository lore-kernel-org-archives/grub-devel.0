Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEvCY-0006Jd-3g
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 21:05:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEvCW-0006JX-1Y
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:05:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEvCQ-0006Gv-Ik
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:04:58 -0400
Received: from [199.232.76.173] (port=39097 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEvCQ-0006Gs-Cf
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:04:54 -0400
Received: from c60.cesmail.net ([216.154.195.49]:61899)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEvCP-0000UT-Ox
	for grub-devel@gnu.org; Thu, 11 Jun 2009 21:04:54 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 21:04:52 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 11 Jun 2009
	21:04:51 -0400
Message-ID: <20090611210451.b7vo6qphws8oswg0-cebfxv@webmail.spamcop.net>
Date: Thu, 11 Jun 2009 21:04:51 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <d7ead6de0906010348n404e046o207766ba3554ac1f@mail.gmail.com>
	<20090611200550.GA28915@thorin>
In-Reply-To: <20090611200550.GA28915@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] savedefault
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
X-List-Received-Date: Fri, 12 Jun 2009 01:05:00 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> +  saved_entry=3D\${chosen_entry}
>> +  save_env saved_entry
>>  EOF
>>    prepare_grub_to_access_device ${GRUB_DEVICE_BOOT} | sed -e "s/^/\t/"
>>    cat << EOF
>
> I think it'd really be a good idea to either factorize this into a functio=
n
> (ala prepare_grub_to_access_device), or make it part of the scripting engi=
ne.

I already mentioned the possibility of having an argument to save_env =20
to allow saving a variable under a different name, e.g.:

save_env --as saved_entry chosen_entry

Another approach would be to allow saving text from the command line:

save_env saved_entry=3D"$chosen_entry"

> I'm afraid of the possibility that later we want to change something =20
>  and can't
> because 3rd party scripts depend on it (this happened with disk selection
> before we had prepare_grub_to_access_device).

I think we would want to use text, not numbers.  We have enough space =20
in the environment for that.  It's more reliable.

--=20
Regards,
Pavel Roskin


