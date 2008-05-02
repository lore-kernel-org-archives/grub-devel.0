Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jryiu-0001kI-DY
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 13:07:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jryis-0001jj-TV
	for grub-devel@gnu.org; Fri, 02 May 2008 13:07:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jryir-0001ie-DF
	for grub-devel@gnu.org; Fri, 02 May 2008 13:07:02 -0400
Received: from [199.232.76.173] (port=54554 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jryir-0001iZ-BD
	for grub-devel@gnu.org; Fri, 02 May 2008 13:07:01 -0400
Received: from mta-out.inet.fi ([195.156.147.13] helo=kirsi1.rokki.sonera.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1Jryiq-0006ac-QY
	for grub-devel@gnu.org; Fri, 02 May 2008 13:07:01 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi1.rokki.sonera.fi (8.0.013.9)
	id 481AE2A70004A73D for grub-devel@gnu.org;
	Fri, 2 May 2008 20:07:00 +0300
Message-ID: <481B4A3A.5020305@nic.fi>
Date: Fri, 02 May 2008 20:07:06 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.12 (Windows/20080213)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200805021936.02614.alon.barlev@gmail.com>	<481B4673.8060701@nic.fi>
	<9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
In-Reply-To: <9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
X-Enigmail-Version: 0.95.6
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02
	long	command-lines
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
X-List-Received-Date: Fri, 02 May 2008 17:07:03 -0000

Alon Bar-Lev wrote:
> On 5/2/08, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrote:
>>  Hi Alon,
>>
>>  So when did vmware stop working? Can you tell me what you did try to =
do to
>> get it working? I have one vmware here handy so I could try it out.
>>
>>  Thanks,
>>  Vesa J=E4=E4skel=E4inen
>=20
> Hi!
>=20
> Stopped working when I installed grub-2 :)
> Working fine with grub-1.
>=20
> I am using vmware-server-1.0.5.80187, with ide configuration also for d=
isks.
>=20
> But anyway... Why don't I get lspci command available if I added this
> to grub-install and see it loaded in lsmod output?

Hi Alon,

Actually I meant that I have used it before in vmware desktop and it=20
worked fine. So I was wondering when it got broken and how did exactly=20
you try it out to reproduce the issue here. Because grub 2 "has to" work=20
in vmware too :)

Eg. tell that you ran this and this. And then did that.

I think lspci might also need some device database. So if it cannot load=20
it may fail. But lets first tackle this vmware problem :)

Thanks,
Vesa J=E4=E4skel=E4inen


