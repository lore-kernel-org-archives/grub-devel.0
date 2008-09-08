Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KciX0-0008NJ-Nr
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 11:19:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KciWz-0008Mb-Pp
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:19:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KciWy-0008L7-5X
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:19:57 -0400
Received: from [199.232.76.173] (port=46433 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KciWx-0008Ku-Vf
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:19:56 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:40612 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KciWx-0006B9-FH
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:19:55 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.inet.fi (8.5.014)
	id 489066C501D9ECC8 for grub-devel@gnu.org;
	Mon, 8 Sep 2008 18:19:55 +0300
Message-ID: <48C542A9.5040106@nic.fi>
Date: Mon, 08 Sep 2008 18:20:09 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48C40B62.7040408@nic.fi> <20080908151327.GB24943@thorin>
In-Reply-To: <20080908151327.GB24943@thorin>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Release Plan update...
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
X-List-Received-Date: Mon, 08 Sep 2008 15:19:58 -0000

Robert Millan wrote:
> On Sun, Sep 07, 2008 at 08:12:02PM +0300, Vesa J=C3=A4=C3=A4skel=C3=A4i=
nen wrote:
>> Hi All,
>>
>> As our release plan is rotting a bit, I zapped current plan on Wiki an=
d
>> here is my proposal for plan targetting 2.0 gold release.
>>
>> =3D=3D 1.97 =3D=3D
>>
>>   Estimate Date:: 2008-??-?? (ASAP)
>>
>>   Release Focus:: General release. Improving usability and stability.
>>
>> =3D=3D 1.98 =3D=3D
>>
>>   Estimate Date:: 2009-??-?? (2009 new years release :) ?)
>>
>>   Release Focus:: Integrating USB and Graphical Menu to baseline.
>> Improving usability and stability.
>=20
> Where do we put the "handlers" patch, and the "move code off startup.S"=
 one?

Anywhere where when they are ready. They aren't really "important" for
functionality. They are just improvements.

>>   Note:: We would like to claim that GRUB 2 is ''beta'' at this stage.
>> ''beta'' means that GRUB 2 has the same usability as GRUB Legacy.
>=20
> I think we surpassed GRUB Legacy in usability already ;-)

We are still missing network and password support at least :) (Thou that
was copy paste from previous milestones ;))



