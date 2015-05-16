Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtlaX-0004bo-HR
	for mharc-grub-devel@gnu.org; Sat, 16 May 2015 19:33:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtlaU-0004aJ-D9
	for grub-devel@gnu.org; Sat, 16 May 2015 19:33:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtlaS-0002b4-TJ
	for grub-devel@gnu.org; Sat, 16 May 2015 19:33:46 -0400
Received: from mail-wg0-x234.google.com ([2a00:1450:400c:c00::234]:34412)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtlaS-0002a9-JC
	for grub-devel@gnu.org; Sat, 16 May 2015 19:33:44 -0400
Received: by wguv19 with SMTP id v19so89223112wgu.1
	for <grub-devel@gnu.org>; Sat, 16 May 2015 16:33:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=opAGaPvyC6/jPcQ6EaAAms2FEXOk4r6MExx23hk3xAc=;
	b=f9CXN8vA3dXfsmAdFuYH3WYuBsWicocNFUCOIgeuWUi8XyK2nOh5kD8sOHzMyc92Zt
	tv8usk0thd8c2Zh+y6tWPRJ7oxfv/FnPP5GjMfMPsy1B6LVg4WLhnBoI4C2Tg2E5Pkz8
	jF7Ct4hxFBljE/m616a27R0CbLAf5UjwCxbSkUInxG32fmhdKuxoft3PO6AfX+znOWG0
	ZjIebtGjtU2FegbL1KkynsQ9seBVENZgfmCc1elxkR1SDTCpG37qA8imxZpNoAvbwMrh
	6I4mdCrsHIE3SSEvHPpTFGxLhh2b+Wei24mY8bioUkWFFz0WZrQpjC2rKrz6EHbssHKJ
	BVig==
X-Received: by 10.194.90.147 with SMTP id bw19mr30456335wjb.60.1431819223725; 
	Sat, 16 May 2015 16:33:43 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.228.66 with HTTP; Sat, 16 May 2015 16:33:03 -0700 (PDT)
In-Reply-To: <55574FCD.4090004@pipping.org>
References: <5548F5AB.4080305@pipping.org>
	<20150505203836.30e66cbc@opensuse.site>
	<554A0948.9050301@pipping.org> <20150506201645.492f1743@opensuse.site>
	<5551D8CF.8080905@pipping.org> <20150512144143.6f4713d0@opensuse.site>
	<5555BC53.9030308@pipping.org>
	<CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>
	<5555CD85.4050804@pipping.org>
	<CAHh2SORRFjzWmVK5UkbPz0YtkmfbKNvwo6vYz26YkK2vYKQosQ@mail.gmail.com>
	<55574FCD.4090004@pipping.org>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sat, 16 May 2015 16:33:03 -0700
Message-ID: <CAHh2SOS2fC6oFTNUMWGzWu7KA4hRQ_mpYVqUDCJc1XQJ0UBY4Q@mail.gmail.com>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::234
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
X-List-Received-Date: Sat, 16 May 2015 23:33:47 -0000

On Sat, May 16, 2015 at 7:10 AM, Sebastian Pipping
<sebastian@pipping.org> wrote:
> On 16.05.2015 05:47, Jordan Uggla wrote:
>>> The setup is a single plain partition in an LVM volume.
>>>
>>> The following commands reproduce the setup (in RAM if /tmp is tmpfs).
>>> With a plain LVM volume, the error is the same tough.
>>>
>>>   # tmpfile="$(mktemp)"
>>>   # echo "${tmpfile}"
>>>   # truncate --size=$((100*1024**2)) "${tmpfile}"
>>>   # loop_device_2="$(losetup --show -f "${tmpfile}")"
>>>   # echo "${loop_device_2}"
>>>   # vgcreate vg "${loop_device_2}"
>>>   # lvcreate --name lv -l 100%free vg
>>>   # sleep 1
>>>
>>>   # parted /dev/vg/lv --script mklabel msdos
>>>   # parted /dev/vg/lv --script mkpart primary ext4 4m 100%
>>>   # sleep 1
>>>   # mkfs.ext4 /dev/mapper/vg-lv1
>>>   # mkdir /mnt/lv-root
>>>   # mount /dev/mapper/vg-lv1 /mnt/lv-root
>>>   # mkdir /mnt/lv-root/boot
>>>   # grub-install --boot-directory=/mnt/lv-root/boot /dev/mapper/vg-lv ;
>>
>> That is a nonsensical grub-install command.
>
> I do not approve of calling nonsense on me.  Don't do that.  Thanks.

I did not intend to insult you, and I'm sorry that my message did.
That said, without a device.map specifying that /dev/mapper/vg-lv will
be seen as a drive from the booting environment, that grub-install
command literally does not make sense. You are telling grub to prepare
an environment that cannot possibly work.

>
>
>> You're telling grub-install that you want grub's boot sector and
>> core.img to be installed to a device that cannot possibly be accessed
>> by your BIOS (unless you have a BIOS that understands LVM). It may be
>> that it should be failing with a better error message, or that there
>> is a better example of what should be working that isn't, but I would
>> never expect this command to work. I'm not even sure what semantics
>> you would expect from this command, and if it happened to do what you
>> wanted it to do in the past I can only imagine that that was a "lucky"
>> quirk of the implementation.
>
> The tempfile and loop device are for (1) not messing with any
> producution LVM volume group of the host system and (2) for being able
> to write to work with RAM rather than wasting disk cycles.
> If that looks wierd to you: it's for reproduction purposes.
> As I wrote above "With a plain LVM volume, the error is the same".

Note that I made no mention of the tempfile or the loop device. The
command makes just as little sense with a plain LVM volume. The part
that makes no sense is installing grub's boot sector to something that
is clearly an LVM volume (without a device.map clarifying that it will
look like a drive at boot).

>
> For the second half, the host BIOS does not have to be able to boot from
> that GRUB since I'm creating a virtual machine image here.  In the mail
> starting this thread I explained:

Using grub-install from a host to install grub for use in a VM (where
the devices involved will be exposed differently to the the VM than
they are to the host) is exactly what the device.map is for. For grub
to properly prepare such a setup (without getting lucky due to a quirk
of the implementation) grub-install needs to know how the devices will
be exposed to the VM.

>
>   "I have a case where grub-install is asked to install to an
>   LVM volume [1] that is later passed to Xen to boot a Xen guest.
>   Inside the Xen guest the LVM volume is seen as a regular hard disk.
>
>   [1] from inside a tool called grmldeboostrap [2], a wrapper around
>       deboostrap installing Debian to a given block device"

Please correct me if I am wrong, but it seemed like in earlier mails
it was said that this does work if you add a device.map entry like
"(hd0) /dev/mapper/vg-lv". If that is the case, then I don't see
anything wrong (except lack of documentation and poor error messages).

I think that "grub-install --boot-directory=/mnt/lv-root/boot
/dev/mapper/vg-lv" without a device.map should not be expected to
work.

I think that "grub-install --boot-directory=/mnt/lv-root/boot
/dev/mapper/vg-lv" with a device.map clarifying the usage of
/dev/mapper/vg-lv as a virtual drive should work.

If you disagree still, and think that the case without a device.map
should work, I ask how you think that grub should detect that this
device is intended to be used with a VM, and how that VM will expose
the device to the guest?

It's much more common in my experience that users pass non-drive
devices to grub-install (usually /dev/md0) because they are confused,
not because they are preparing a VM where that device will show up as
a drive. I do not think that it is good to always assume that a device
passed to grub-install will be exposed as drive at boot. I think to
make such an assumption, and have grub-install not error out, would
lead to users thinking that "grub-install /dev/mapper/vg-lv" or
"grub-install /dev/md0" on their non virtual machine setups had
succeeded, where it had actually silently broken their ability to
boot.

All of that said, we don't currently protect users from this in all
cases, and we certainly could to a much better job of reporting
helpful error messages, and providing further documentation in the
manual, to help users understand and correct the problem.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

