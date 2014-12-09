Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XyTOY-0005ds-KP
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2014 17:36:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51838)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyTOR-0005d5-Ku
	for grub-devel@gnu.org; Tue, 09 Dec 2014 17:36:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyTOM-0008Sm-8i
	for grub-devel@gnu.org; Tue, 09 Dec 2014 17:36:31 -0500
Received: from rgout0401.bt.lon5.cpcloud.co.uk ([65.20.0.214]:32727)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyTOM-0008Se-1V
	for grub-devel@gnu.org; Tue, 09 Dec 2014 17:36:26 -0500
Received: from [192.168.1.65] (86.179.2.29) by rgout04.bt.lon5.cpcloud.co.uk
	(8.6.122.06) (authenticated as ashton.models@btinternet.com)
	id 547ADEBD013F0D06; Tue, 9 Dec 2014 22:36:18 +0000
Message-ID: <54877968.8030508@zen.co.uk>
Date: Tue, 09 Dec 2014 22:36:24 +0000
From: Barry Jackson <zen25000@zen.co.uk>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Query about GRUB_ENABLE_CRYPTODISK
References: <5486EC88.1010908@zen.co.uk>
	<20141209212740.4d1f3ded@opensuse.site>
In-Reply-To: <20141209212740.4d1f3ded@opensuse.site>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 65.20.0.214
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Dec 2014 22:36:37 -0000

On 09/12/14 18:27, Andrei Borzenkov wrote:
> =D0=92 Tue, 09 Dec 2014 12:35:20 +0000
> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> Hello,
>> In Mageia it has been proposed that GRUB_ENABLE_CRYPTODISK=3Dy be made=
 the
>> default setting in /etc/default/grub for all installations, whether th=
ey
>> use encryption or not.
>
> The discussion happens every now and then.
>
> http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00112.html

OK, thanks for the link.

In the case of Mageia the default installation puts everything required=20
by grub under /boot, so AFAICT this should not cause a problem.

Am I correct Andrei in thinking that you originally packaged grub2 for=20
Mandriva? (There is/was a comment with "(bor)" in the spec which made me=20
wonder) :)

Regards,
Barry

