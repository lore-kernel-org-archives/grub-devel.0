Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XyUCK-0004CG-OY
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2014 18:28:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60707)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyUCD-0004Bv-6n
	for grub-devel@gnu.org; Tue, 09 Dec 2014 18:28:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyUC7-0005Uz-RQ
	for grub-devel@gnu.org; Tue, 09 Dec 2014 18:27:57 -0500
Received: from rgout0501.bt.lon5.cpcloud.co.uk ([65.20.0.222]:16182)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1XyUC7-0005Ut-JA
	for grub-devel@gnu.org; Tue, 09 Dec 2014 18:27:51 -0500
Received: from [192.168.1.65] (86.179.2.29) by rgout05.bt.lon5.cpcloud.co.uk
	(8.6.122.06) (authenticated as ashton.models@btinternet.com)
	id 54842BDC005A1D5B for grub-devel@gnu.org;
	Tue, 9 Dec 2014 23:27:49 +0000
Message-ID: <54878575.6090501@zen.co.uk>
Date: Tue, 09 Dec 2014 23:27:49 +0000
From: Barry Jackson <zen25000@zen.co.uk>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.3.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Query about GRUB_ENABLE_CRYPTODISK
References: <5486EC88.1010908@zen.co.uk>	<20141209212740.4d1f3ded@opensuse.site>
	<54877968.8030508@zen.co.uk>
In-Reply-To: <54877968.8030508@zen.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 65.20.0.222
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
X-List-Received-Date: Tue, 09 Dec 2014 23:28:02 -0000

On 09/12/14 22:36, Barry Jackson wrote:
> On 09/12/14 18:27, Andrei Borzenkov wrote:
>> =D0=92 Tue, 09 Dec 2014 12:35:20 +0000
>> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>> Hello,
>>> In Mageia it has been proposed that GRUB_ENABLE_CRYPTODISK=3Dy be mad=
e the
>>> default setting in /etc/default/grub for all installations, whether t=
hey
>>> use encryption or not.
>>
>> The discussion happens every now and then.
>>
>> http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00112.html
>
> OK, thanks for the link.
>
> In the case of Mageia the default installation puts everything required
> by grub under /boot, so AFAICT this should not cause a problem.

... but it does.

I found time to do some testing, and adding it to the config on a system=20
with no encryption at all causes an error message:
error: device name required.

this seems to be triggered by this line which grub-mkconfig adds to=20
grub.cfg:

cryptomount -u

this causes a "Press any key to continue" message.
In practice the boot continues after about a 10 second delay without=20
pressing a key.

I have confirmed this in VM and real h/w.

