Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtcnP-0000d0-84
	for mharc-grub-devel@gnu.org; Sat, 16 May 2015 10:10:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YtcnL-0000cD-Of
	for grub-devel@gnu.org; Sat, 16 May 2015 10:10:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YtcnI-0000Dq-HU
	for grub-devel@gnu.org; Sat, 16 May 2015 10:10:27 -0400
Received: from smtprelay06.ispgateway.de ([80.67.31.103]:47792)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1YtcnI-0000DZ-4h
	for grub-devel@gnu.org; Sat, 16 May 2015 10:10:24 -0400
Received: from [78.52.97.156] (helo=[192.168.1.2])
	by smtprelay06.ispgateway.de with esmtpsa
	(TLSv1.2:DHE-RSA-AES128-SHA:128) (Exim 4.84)
	(envelope-from <sebastian@pipping.org>) id 1YtcnG-0000Wn-CY
	for grub-devel@gnu.org; Sat, 16 May 2015 16:10:22 +0200
Message-ID: <55574FCD.4090004@pipping.org>
Date: Sat, 16 May 2015 16:10:21 +0200
From: Sebastian Pipping <sebastian@pipping.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Thunderbird/31.5.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
References: <5548F5AB.4080305@pipping.org>	<20150505203836.30e66cbc@opensuse.site>	<554A0948.9050301@pipping.org>
	<20150506201645.492f1743@opensuse.site>	<5551D8CF.8080905@pipping.org>
	<20150512144143.6f4713d0@opensuse.site>	<5555BC53.9030308@pipping.org>	<CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>	<5555CD85.4050804@pipping.org>
	<CAHh2SORRFjzWmVK5UkbPz0YtkmfbKNvwo6vYz26YkK2vYKQosQ@mail.gmail.com>
In-Reply-To: <CAHh2SORRFjzWmVK5UkbPz0YtkmfbKNvwo6vYz26YkK2vYKQosQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Df-Sender: aGFydHdvcmtAYmluZXJhLmRl
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 80.67.31.103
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
X-List-Received-Date: Sat, 16 May 2015 14:10:29 -0000

On 16.05.2015 05:47, Jordan Uggla wrote:
>> The setup is a single plain partition in an LVM volume.
>>
>> The following commands reproduce the setup (in RAM if /tmp is tmpfs).
>> With a plain LVM volume, the error is the same tough.
>>
>>   # tmpfile="$(mktemp)"
>>   # echo "${tmpfile}"
>>   # truncate --size=$((100*1024**2)) "${tmpfile}"
>>   # loop_device_2="$(losetup --show -f "${tmpfile}")"
>>   # echo "${loop_device_2}"
>>   # vgcreate vg "${loop_device_2}"
>>   # lvcreate --name lv -l 100%free vg
>>   # sleep 1
>>
>>   # parted /dev/vg/lv --script mklabel msdos
>>   # parted /dev/vg/lv --script mkpart primary ext4 4m 100%
>>   # sleep 1
>>   # mkfs.ext4 /dev/mapper/vg-lv1
>>   # mkdir /mnt/lv-root
>>   # mount /dev/mapper/vg-lv1 /mnt/lv-root
>>   # mkdir /mnt/lv-root/boot
>>   # grub-install --boot-directory=/mnt/lv-root/boot /dev/mapper/vg-lv ;
> 
> That is a nonsensical grub-install command.

I do not approve of calling nonsense on me.  Don't do that.  Thanks.


> You're telling grub-install that you want grub's boot sector and
> core.img to be installed to a device that cannot possibly be accessed
> by your BIOS (unless you have a BIOS that understands LVM). It may be
> that it should be failing with a better error message, or that there
> is a better example of what should be working that isn't, but I would
> never expect this command to work. I'm not even sure what semantics
> you would expect from this command, and if it happened to do what you
> wanted it to do in the past I can only imagine that that was a "lucky"
> quirk of the implementation.

The tempfile and loop device are for (1) not messing with any
producution LVM volume group of the host system and (2) for being able
to write to work with RAM rather than wasting disk cycles.
If that looks wierd to you: it's for reproduction purposes.
As I wrote above "With a plain LVM volume, the error is the same".

For the second half, the host BIOS does not have to be able to boot from
that GRUB since I'm creating a virtual machine image here.  In the mail
starting this thread I explained:

  "I have a case where grub-install is asked to install to an
  LVM volume [1] that is later passed to Xen to boot a Xen guest.
  Inside the Xen guest the LVM volume is seen as a regular hard disk.

  [1] from inside a tool called grmldeboostrap [2], a wrapper around
      deboostrap installing Debian to a given block device"

Best,



Sebastian


