Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b8okG-0002GR-EP
	for mharc-grub-devel@gnu.org; Fri, 03 Jun 2016 09:02:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34348)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1b8okE-0002Dm-4r
	for grub-devel@gnu.org; Fri, 03 Jun 2016 09:02:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1b8ok9-000892-Vt
	for grub-devel@gnu.org; Fri, 03 Jun 2016 09:02:33 -0400
Received: from outbound-relay1.guardedhost.com ([216.239.133.201]:10003)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aperry@snowmoose.com>) id 1b8ok9-00088j-Qz
	for grub-devel@gnu.org; Fri, 03 Jun 2016 09:02:29 -0400
Received: from ten-mx05.omnis.com (ten-mx05.omnis.com [216.239.133.152])
	by outbound-relay.guardedhost.com (Postfix) with ESMTP id
	3rLklR4bRrz42Gn
	for <grub-devel@gnu.org>; Fri,  3 Jun 2016 13:02:27 +0000 (GMT)
Received: from alan-perrys-macbook-pro.local
	(S0106000d48161de5.ek.shawcable.net [24.66.232.116])
	(Authenticated sender: aperry@snowmoose.com)
	by ten-mx05.omnis.com (Postfix) with ESMTPA id 3rLklR000Fzymr
	for <grub-devel@gnu.org>; Fri,  3 Jun 2016 13:02:26 +0000 (GMT)
Subject: Re: Question: How to force GRUB module dependency?
To: grub-devel@gnu.org
References: <CAA0a8nUVvpiEsPKz7-1tR0KnvQ9AphiHsNgN3KWksVS9JKrmFw@mail.gmail.com>
	<CAEaD8JNXwR6nJMLEKaZNFmrLVebCywmsWg1ezpV=j8Fx0g6CGA@mail.gmail.com>
From: Alan Perry <aperry@snowmoose.com>
Organization: Snowmoose Software
Message-ID: <c50f69f4-0f44-f9d2-f167-ac205ecb87de@snowmoose.com>
Date: Fri, 3 Jun 2016 06:02:31 -0700
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.11; rv:45.0)
	Gecko/20100101 Thunderbird/45.1.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNXwR6nJMLEKaZNFmrLVebCywmsWg1ezpV=j8Fx0g6CGA@mail.gmail.com>
Content-Type: text/plain; charset=windows-1252; format=flowed
X-Virus-Scanned: clamav-milter 0.98.6 at ten-mx05.omnis.com
X-Virus-Status: Clean
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse-Id: bd709cd0-bdfe-410e-b9ae-0f13bb8e2c24
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 216.239.133.201
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Jun 2016 13:02:35 -0000

I think that I recognize this issue. There is a direct call into a=20
driver to get the device handle. If you want to substitute that driver,=20
then the substitute driver needs to have that same global function.

There should be a better way to get that device handle than calling=20
directly into the driver.

alan

On 6/2/16 12:17 PM, Vladimir 'phcoder' Serbinenko wrote:
>
> No. And you shouldn't have the 2 different global functions named. Why=20
> can't you just rename one of the functions?
>
>
> Le jeu. 2 juin 2016 21:16, Mat Troi <mattroisang@gmail.com=20
> <mailto:mattroisang@gmail.com>> a =E9crit :
>
>     Hi,
>
>     If there are two modules that have the same function names.  Is
>     there a way to force a 3rd module to pick up the right dependency?
>
>     For example:
>     Mod A and mod B both contain function_foo
>
>     Mod C uses function_foo.
>
>     Right now, mod C is using function_foo in mod B, is there a way I
>     can force mod C to use function_foo in mod A?
>
>     Thanks,
>     Mat Troi
>


