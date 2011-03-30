Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4jyo-0004pM-KA
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 21:13:50 -0400
Received: from [140.186.70.92] (port=50826 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4jyk-0004n7-Jn
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:13:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4jyc-00036m-Vi
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:13:40 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:36564)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1Q4jyc-00036f-NI
	for grub-devel@gnu.org; Tue, 29 Mar 2011 21:13:38 -0400
Received: by qwa26 with SMTP id 26so667292qwa.0
	for <grub-devel@gnu.org>; Tue, 29 Mar 2011 18:13:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=B4nX3Arsrj+gPjkYCo1gNRASLL7KeQEAS5VU2xBIv/4=;
	b=iu30DavprnXqoi8OrZjXJXAW5hyoAS8OS3ANH3aH+sO2iALy9zIujhMYru9Im96Q3F
	z3uaXHIDP/l9Ol0YKAxm5PZNIj9feP1GjnRT1gsxJGn3h4gfK01MFgJjT/eEHb2zbSq5
	QVFHrhhxi4unaKEzRaIRQ93owq2rBKmxxLtYQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=LhSaehn1R+lRWqVU2CQy/P3fXUirjyR1pZwCyAXus6B5/W630jBkNbGq3yfutAnkwI
	N/IirpOOIfktafBDOnQY6G6FK08rta0qjrVax0YjCpA+y7mnHJkOnFHfgSVD8Lj4hyUS
	0ytiXVXaRffb+K62U8hr21RtIuK2OEdxlXpC4=
MIME-Version: 1.0
Received: by 10.229.51.134 with SMTP id d6mr485784qcg.89.1301447618296; Tue,
	29 Mar 2011 18:13:38 -0700 (PDT)
Received: by 10.229.77.221 with HTTP; Tue, 29 Mar 2011 18:13:38 -0700 (PDT)
In-Reply-To: <4D927E3C.6030507@cfl.rr.com>
References: <581902.96324.qm@web63504.mail.re1.yahoo.com>
	<AANLkTikT3M9CeqQo_BPG5s0b2dHmo4ZMzgh5USjRZKBy@mail.gmail.com>
	<4D927E3C.6030507@cfl.rr.com>
Date: Tue, 29 Mar 2011 20:13:38 -0500
Message-ID: <AANLkTikGK7uH6D7FegnVfRZmzGZy4G-+AbytntTrdSf5@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: Phillip Susi <psusi@cfl.rr.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.216.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Gus Zernial <gus_zernial@yahoo.com>
Subject: Re: Out of Memory Error
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Mar 2011 01:13:49 -0000

> On 03/29/2011 05:48 PM, richardvoigt@gmail.com wrote:
>> Which SSD? =C2=A0This sounds rather like the infamous OCZ time warp. =C2=
=A0Are
>> other changes made to the SSD lost, or only the boot sector?

On Tue, Mar 29, 2011 at 7:50 PM, Phillip Susi <psusi@cfl.rr.com> wrote:
> What OCZ time warp? =C2=A0I have an OCZ SSD and don't have any trouble wi=
th
> it. =C2=A0Hadn't noticed anything about this on their forums either.

I don't have any trouble with mine either, but it seems to plague
certain systems.  It was discussed extensively during the most recent
firmware release cycle, which is how I learned about it.

http://www.ocztechnologyforum.com/forum/search.php?securitytoken=3Dguest&do=
=3Dprocess&query=3D%22time%20warp%22

