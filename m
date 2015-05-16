Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YtT5N-0002Vs-Ov
	for mharc-grub-devel@gnu.org; Fri, 15 May 2015 23:48:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtT5K-0002V5-Md
	for grub-devel@gnu.org; Fri, 15 May 2015 23:48:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtT5J-0001W6-61
	for grub-devel@gnu.org; Fri, 15 May 2015 23:48:22 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:36541)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1YtT5I-0001Vw-Ud
	for grub-devel@gnu.org; Fri, 15 May 2015 23:48:21 -0400
Received: by wizk4 with SMTP id k4so12572623wiz.1
	for <grub-devel@gnu.org>; Fri, 15 May 2015 20:48:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=D4UXUJU948DMiU1AJFRkORAj4+RV3KwBD8F7x2awF4s=;
	b=r4MnnHNd2+MKBE2YsJwZB8w42AxUsVm6Fzx7+26ivyQFodYAknki6h1jmTFt+4i3BD
	IOUtKZi983ZHnjO2ShiVIJAXdElW1eNlj7GdIKjO/RDDX7NJSSpailo7CQqP3rqAUVHl
	zSEyDuR2DuxuSfpqkAl98UCmjMQ/LZwsImuEEs12GaLc4BNGeuPLsw3TuqTR/Tc3FUKj
	JJ6FCeG79x4Cls1C54lIMAZmLRQ3UK4dbXk4tVwhD5tFiXlU4ug3k7yF9U/klclYQc7m
	8Td7D/NKXEVomkD4Wz8y/R3Cyh1EapPuWJgjaMyuLO8p0bKf7VWHpYZ52pFz5r6EFcE4
	eR8Q==
X-Received: by 10.194.90.147 with SMTP id bw19mr23798859wjb.60.1431748099476; 
	Fri, 15 May 2015 20:48:19 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.228.66 with HTTP; Fri, 15 May 2015 20:47:38 -0700 (PDT)
In-Reply-To: <5555CD85.4050804@pipping.org>
References: <5548F5AB.4080305@pipping.org>
	<20150505203836.30e66cbc@opensuse.site>
	<554A0948.9050301@pipping.org> <20150506201645.492f1743@opensuse.site>
	<5551D8CF.8080905@pipping.org> <20150512144143.6f4713d0@opensuse.site>
	<5555BC53.9030308@pipping.org>
	<CAA91j0VWd5Jm2jbvHFWUS5TLoj4gXxb9NS-aK=F9rKVRimiTwg@mail.gmail.com>
	<5555CD85.4050804@pipping.org>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Fri, 15 May 2015 20:47:38 -0700
Message-ID: <CAHh2SORRFjzWmVK5UkbPz0YtkmfbKNvwo6vYz26YkK2vYKQosQ@mail.gmail.com>
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Sat, 16 May 2015 03:48:24 -0000

On Fri, May 15, 2015 at 3:42 AM, Sebastian Pipping
<sebastian@pipping.org> wrote:
> Hello Andrei,
>
>
> On 05/15/2015 11:34 AM, Andrei Borzenkov wrote:
>> On Fri, May 15, 2015 at 12:28 PM, Sebastian Pipping
>> <sebastian@pipping.org> wrote:
>>>
>>> I understand that some relations may be hard to impossible to detect.
>>> The cases that I have are plain parent-child relations, though.
>>> It would rock the house to get these cases covered again.
>>>
>>> (On a side note, text "unknown device type loop0" looks like a bug to me
>>> since "loop0" is not a type.)
>>
>> It comes from Open Firmware part. May be it should be downgraded to
>> Info. But as long as it happens in grub-probe only it is OK.
>
> my point was more about the text of the error message.
>
>
>>>>>> Half working solution would be to assume that it is always child map.
>>>>>>
>>>>>> Or you can take shortcut and assume that /dev/mapper/XXXXpY is
>>>>>> partition of /dev/mapper/XXX but you still will need to verify it.
>>>>>>
>>>>>> Patches are welcome.
>>>>>
>>>>> I am still wondering: how come it was working in GRUB 2.00 but now
>>>>> longer is?
>>>>>
>>>>
>>>> But by you said in previous message that HEAD works? Not sure how
>>>> though :)
>>>
>>> That referred to the '(hd0)'-parameter-with-device-map case, only.
>>>
>>> This patch to grml-debootstrap says best what has stopped working:
>>> https://github.com/hartwork/grml-debootstrap/commit/a705ff45c2d053b0d90ec51700e2d25a760106f3
>>>
>>
>> Could you please describe your exact configuration that does not work
>> (including all devices and their relationships) and what does not
>> work? Sorry if you did it already but I somehow lost track here.
>
> Sure.
>
> The setup is a single plain partition in an LVM volume.
>
> The following commands reproduce the setup (in RAM if /tmp is tmpfs).
> With a plain LVM volume, the error is the same tough.
>
>   # tmpfile="$(mktemp)"
>   # echo "${tmpfile}"
>   # truncate --size=$((100*1024**2)) "${tmpfile}"
>   # loop_device_2="$(losetup --show -f "${tmpfile}")"
>   # echo "${loop_device_2}"
>   # vgcreate vg "${loop_device_2}"
>   # lvcreate --name lv -l 100%free vg
>   # sleep 1
>
>   # parted /dev/vg/lv --script mklabel msdos
>   # parted /dev/vg/lv --script mkpart primary ext4 4m 100%
>   # sleep 1
>   # mkfs.ext4 /dev/mapper/vg-lv1
>   # mkdir /mnt/lv-root
>   # mount /dev/mapper/vg-lv1 /mnt/lv-root
>   # mkdir /mnt/lv-root/boot
>   # grub-install --boot-directory=/mnt/lv-root/boot /dev/mapper/vg-lv ;

That is a nonsensical grub-install command.

You're telling grub-install that you want grub's boot sector and
core.img to be installed to a device that cannot possibly be accessed
by your BIOS (unless you have a BIOS that understands LVM). It may be
that it should be failing with a better error message, or that there
is a better example of what should be working that isn't, but I would
never expect this command to work. I'm not even sure what semantics
you would expect from this command, and if it happened to do what you
wanted it to do in the past I can only imagine that that was a "lucky"
quirk of the implementation.

-- 
Jordan Uggla (Jordan_U on irc.freenode.net)

