Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b9sum-0007QP-43
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2016 07:41:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40283)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1b9suB-000724-9g
	for grub-devel@gnu.org; Mon, 06 Jun 2016 07:41:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1b9su4-0006U4-Ca
	for grub-devel@gnu.org; Mon, 06 Jun 2016 07:41:15 -0400
Received: from rgout0306.bt.lon5.cpcloud.co.uk ([65.20.0.212]:1545)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zen25000@zen.co.uk>) id 1b9su4-0006Ow-2v
	for grub-devel@gnu.org; Mon, 06 Jun 2016 07:41:08 -0400
Received: from [192.168.1.65] (86.147.56.237) by rgout03.bt.lon5.cpcloud.co.uk
	(8.6.122.06) (authenticated as ashton.models@btinternet.com)
	id 574D848B00FE22BA; Mon, 6 Jun 2016 12:20:40 +0100
Reply-To: zen25000@zen.co.uk
Subject: Re: grub-lnstall option (UEFI) for chainloading
References: <5517EBD8.8070901@zen.co.uk>
	<20150329161224.5192abb7@opensuse.site> <5519183F.2040509@gmail.com>
	<CAA91j0Vq6CZd4i-8HfZA--=tS6vDtHLVRHkc3wddLyB3kr8GeA@mail.gmail.com>
	<5571AA84.9060105@zen.co.uk> <20150606113831.44c54ebd@opensuse.site>
	<55EE0413.6010800@zen.co.uk>
	<CAA91j0WcnoPd-SOyH=r-DFnDhZimn=4MWNzThZB1RpwBzNmcrQ@mail.gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Barry Jackson <zen25000@zen.co.uk>
Message-ID: <0ac52603-f3bb-1c86-92a4-6a919defe797@zen.co.uk>
Date: Mon, 6 Jun 2016 12:20:40 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.1.1
MIME-Version: 1.0
In-Reply-To: <CAA91j0WcnoPd-SOyH=r-DFnDhZimn=4MWNzThZB1RpwBzNmcrQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 65.20.0.212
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
X-List-Received-Date: Mon, 06 Jun 2016 11:41:50 -0000

On 12/10/15 10:31, Andrei Borzenkov wrote:
> On Tue, Sep 8, 2015 at 12:39 AM, Barry Jackson <zen25000@zen.co.uk> wro=
te:
>> On 06/06/15 09:38, Andrei Borzenkov wrote:
>>>
>>> =D0=92 Fri, 05 Jun 2015 14:56:20 +0100
>>> Barry Jackson <zen25000@zen.co.uk> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>
>>>> Any progress on this?
>>>>
>>>
>>>
>>> Not really, sorry. Do you have any suggestion how such option should =
be
>>> named?
>>>
>>
>> Sorry for delay - this got lost in the noise.
>>
>> Well something like --no-id-or-nvram ??
>>
>> Not really bothered about the name! :)
>
> I was about to suggest a patch when I realized that this probably is
> currently useless on EFI. I.e. to actually chainload grub on EFI it
> must reside on a partition accessible by firmware which practically
> means it should be ESP.
>
> Unless someone submits patch to make grub2 EFI core.img multiboot2
> compliant with tag to skip ExitBootServices.
>
> Does chainloading from /boot/grub actually work for you on EFI? Could
> you explain your configuration in more details?
>

Sorry for the long delay I missed your reply. We could really do with a=20
patch for this as Mageia 6 is in freeze. ;)

Yes it works fine from a separate small grub2 partition.

The grub2 install to the small dedicated grub2 partition is installed by=20
my script here: https://wiki.mageia.org/en/User_talk:Barjac

This is my current grub.cfg created by the script:

set default=3D"0"
set timeout=3D10

if loadfont unicode ; then
   set gfxmode=3D1024x768x32
   insmod all_video
   insmod gfxterm
   set locale_dir=3D/locale
   set lang=3Den_GB
   insmod gettext
fi
terminal_output gfxterm
insmod part_gpt
insmod ext2

# Theme
insmod gfxmenu
loadfont /grub2/themes/maggy/MageiaLogo-Bold-16.pf2
loadfont /grub2/themes/maggy/MageiaLogo-Bold-20.pf2
loadfont /grub2/themes/maggy/MageiaLogo-Bold-28.pf2
loadfont /grub2/themes/maggy/MageiaLogo-Regular-20.pf2
insmod png
set theme=3D/grub2/themes/maggy/theme.txt
export theme

menuentry 'Mageia 6 on /dev/sda7' {
search --no-floppy --fs-uuid --set=3Droot=20
"a5ea7e67-7d24-4ecd-8271-fe662c87f258"
chainloader /boot/grub2/x86_64-efi/core.efi
}

menuentry 'Mageia 5  on /dev/sda4' {
search --no-floppy --fs-uuid --set=3Droot=20
"6e0e6790-c318-4bbe-b3cf-e925391b4d16"
chainloader /boot/grub2/x86_64-efi/core.efi
}

menuentry 'Mageia 6  on /dev/sda5' {
search --no-floppy --fs-uuid --set=3Droot=20
"18c8d8d4-dee6-4219-9dbf-a96d439ea76e"
chainloader /boot/grub2/x86_64-efi/core.efi
}


