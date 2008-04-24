Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jp50g-0002RN-NK
	for mharc-grub-devel@gnu.org; Thu, 24 Apr 2008 13:13:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jp50e-0002Nf-MJ
	for grub-devel@gnu.org; Thu, 24 Apr 2008 13:13:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jp50d-0002Mp-9T
	for grub-devel@gnu.org; Thu, 24 Apr 2008 13:13:24 -0400
Received: from [199.232.76.173] (port=50153 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jp50d-0002Md-4L
	for grub-devel@gnu.org; Thu, 24 Apr 2008 13:13:23 -0400
Received: from pne-smtpout4-sn1.fre.skanova.net ([81.228.11.168])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1Jp50c-0008Aq-OS
	for grub-devel@gnu.org; Thu, 24 Apr 2008 13:13:22 -0400
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn1.fre.skanova.net
	(7.3.129) id 47A7970A004AA1D4 for grub-devel@gnu.org;
	Thu, 24 Apr 2008 19:13:21 +0200
Message-ID: <4810BFB5.6020200@nic.fi>
Date: Thu, 24 Apr 2008 20:13:25 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <480D0056.8030603@nic.fi>
	<8763u8j41z.fsf@xs4all.nl>	<480FAC00.10904@nic.fi>
	<87ve277q8v.fsf@xs4all.nl>
In-Reply-To: <87ve277q8v.fsf@xs4all.nl>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Google's Summer of Code 2008 / GRUB 2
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
X-List-Received-Date: Thu, 24 Apr 2008 17:13:25 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>>> First of all, the code.  I think it would be a good idea if I would
>>> send in patches for my code so it will be immediately integrated into
>>> GRUB 2.  This would work as everyone will make sure that this code
>>> will not be touched by anyone and patches to this will be ignored.
>>> Otherwise I can work in a branch, my own bzr repository or whatever.
>>> I hope I will get feedback on this :-)
>> Please remember that after GSoC coding period is over you have to
>> upload your code to Google Code as per:
>>
>> 12. Student uploads completed code to a Google Code hosted project.
>>
>> http://code.google.com/opensource/gsoc/2008/faqs.html#0.1_program_work=
s
>=20
> Yes, I know.  All I upload has to be my code.  But working in CVS is
> not a problem, as long as nobody touches my code.  Otherwise I have to
> keep it separate and merge at the end of the project.  So I can post
> small pieces of code and merge often, or merge at once at the end.
> What is preferred?

Although we have people that would like to test out your code while in=20
development, lets keep it clean for every party what is yours and what=20
is not. So use git, bzr, or what ever tool and try to keep in sync with=20
HEAD. In meanwhile you can provide patches or tarballs of your build if=20
people want to test it out.

When GSoC is completed then we will merge your code. Anyway, I think it=20
will be quite isolated in yours case.

And also what Robert said about stability...

Thanks,
Vesa J=E4=E4skel=E4inen



