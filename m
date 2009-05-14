Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4Uoc-0002IO-H7
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 02:53:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4Uoa-0002I3-Se
	for grub-devel@gnu.org; Thu, 14 May 2009 02:53:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4Uoa-0002Hr-DZ
	for grub-devel@gnu.org; Thu, 14 May 2009 02:53:12 -0400
Received: from [199.232.76.173] (port=33415 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4Uoa-0002Ho-Bc
	for grub-devel@gnu.org; Thu, 14 May 2009 02:53:12 -0400
Received: from mx20.gnu.org ([199.232.41.8]:45518)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1M4UoZ-0001yL-Pk
	for grub-devel@gnu.org; Thu, 14 May 2009 02:53:11 -0400
Received: from ey-out-1920.google.com ([74.125.78.146])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M4UoZ-0005ES-5L
	for grub-devel@gnu.org; Thu, 14 May 2009 02:53:11 -0400
Received: by ey-out-1920.google.com with SMTP id 13so260340eye.24
	for <grub-devel@gnu.org>; Wed, 13 May 2009 23:53:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FKUkrLq3IUnfaaCGLqLzJBSLmRO63KayLfPuxnF/Mtk=;
	b=DntPOasCfvHbhImlw5Qx0/iAUYAW2KxJH6c1N/wtMgg32cQb4UlzpnZ3IgLy7NowF9
	JzJ3DYCti/c14ddcMLFxUOZn5flQzfdm7Ji6ciK7eBk2TwteBQmYZDM56D4asZJ+5zi3
	mDaFrbM6Gn9hRsEtWJidD4csbyWgi9N5GQK24=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vH46XYXVONwB4ALkGO3KlZ4wuTHWGq9JW1MzncdA0rqxPMU+knI1T3kAwx3cwNlkWF
	/tKsdzV4SfeJSOF8UJs1+JWWAgo0/ccUJoZW6rW9HlIpA7EHm3uuPVeEIXSEBvBudGDi
	6K4u8s9iGstsvjZDqMzRTAnpsBh1kJ7ul99zo=
MIME-Version: 1.0
Received: by 10.210.20.17 with SMTP id 17mr2306303ebt.38.1242283989661; Wed, 
	13 May 2009 23:53:09 -0700 (PDT)
In-Reply-To: <1242265918.21129.27.camel@mj>
References: <49E3E0FB.1070907@verizon.net> <1241384352.2442.133.camel@ct>
	<1241393832.6586.35.camel@accesodirecto.casa>
	<1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
Date: Thu, 14 May 2009 08:53:09 +0200
Message-ID: <d7ead6de0905132353g6cf38dc7qdc7851c71863c5f6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Thu, 14 May 2009 06:53:13 -0000

On Thu, May 14, 2009 at 3:51 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2009-05-09 at 17:42 +0200, Javier Mart=EDn wrote:
>
>> OK, I have a good feeling about this version of the patch. Most
>> importantly, it still works!!
>
> I have committed your patch after a cleanup. =A0My changes were following=
:
>
> grub_drivemap_int13_handler_base and grub_drivemap_int13_handler have
> been merged.
>
> grub_drivemap_int13_oldhandler points directly to the ljmp argument
> (other GRUB sources do it too, jump look for 0xea).
>
> %si is not used anymore.
>
> Tabs are used consistently in drivemap_int13h.S
>
> Many variables have been renamed.
>
> Constants have been brought to the top level and marked as such.
>
> Logic in uninstall_int13_handler() has been fixed.
>
> Some messages have been clarified. =A0In particularly, biosdisk is called
> osdisk now, as it's what the OS sees. =A0I was thinking of "payload" or
> "loadee" as more generic terms, but it can be confusing to the users.
osdisk isn't less confusing than biosdisk. I already can see the users
doing things like
drivemap ata1 C:
and asking why it fails. mapfrom and mapto are much better
>
> My check for drivemap with no arguments was wrong, fixed now.
>
> Added missing line ends in all outputs.
>
> Removed INT13H_REBASE and INT13H_TONEWADDR, as they were used only once.
>
> Comments have been improved.
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


