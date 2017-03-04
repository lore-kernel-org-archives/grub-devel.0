Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ckCds-0004IN-40
	for mharc-grub-devel@gnu.org; Sat, 04 Mar 2017 11:34:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37804)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1ckCdp-0004I4-H9
	for grub-devel@gnu.org; Sat, 04 Mar 2017 11:34:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1ckCdo-0002eB-BH
	for grub-devel@gnu.org; Sat, 04 Mar 2017 11:34:45 -0500
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:34458)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1ckCdo-0002e4-58
	for grub-devel@gnu.org; Sat, 04 Mar 2017 11:34:44 -0500
Received: by mail-oi0-x232.google.com with SMTP id m124so69083606oig.1
	for <grub-devel@gnu.org>; Sat, 04 Mar 2017 08:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=QKArDNT3h9q3jAcFd0XOTL0G7Y8uScs2tfMElkwbSCc=;
	b=ww2X7y9/6JtoNMxc8LPUWX/aF7IQvLEa4Agmz61Xm4Gw7b+jRsg7zZ2j9UDwIiXRSH
	PU/NKJjXndosW5ejmpWU1qKUyZ5fUZI5isNEc1fY7Dwbg93Dyl9L5orh2NDM2KjCjGqe
	fDa8uAHsfG24cbEb6hopQ62iL1/bV3yuYR8HbcELZliy5DTiJccQ0WHL423CDtImoGdL
	nNfcN+4BfZyUy/P+M9BBFYJxLQcNdp7Xu4UI+TxJWNWGUJPxzhZRkiu7TjPwNZmK8acc
	nOU0vhrh5T1RqOo1lZ+7iNq7gOXRufBaqlIztP5NV8/UrzAd4Y+i3mFTpSjiL6d4pmWP
	0sKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=QKArDNT3h9q3jAcFd0XOTL0G7Y8uScs2tfMElkwbSCc=;
	b=nitkibvFDzkmemuzKQ6+3oEtbHZrELHccyBn4vLM5Al7ZuE2eA20TZbgDOTq+kfPxq
	hL+QU87vTdejZjjMynqy7jbQ7VRhiT07EhxGvrKQecaSNSZwRIkJcb5Io8ohttUdFtqQ
	vWQGXuY9oYg89eLjviNSjIipcDWO5XgtG2spFUFklMu3PseTi5/69G+JoBSIb4bfMg5M
	4ZlHKG0ns/jWMtaNkr1vED7c6ASn6P+rRZlxtuVWLneWmLyp/+IEsWwCUWdWfRQronCs
	wrSWjBF6GBj6Wxwfq5FGr6Wi6chtxII1vxy1ASQHDl9l05kvK9BdCr2xTTKQhA836elY
	vBNw==
X-Gm-Message-State: AMke39mExieg0c90NnzlWMeUP2eIojRWrdNgwrip/NXH2kpdI5z5+gRowR6b4R1qHrzFbx/PMDpEV6AQd2pNfg==
X-Received: by 10.202.87.13 with SMTP id l13mr1691682oib.182.1488645283022;
	Sat, 04 Mar 2017 08:34:43 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.129.16 with HTTP; Sat, 4 Mar 2017 08:34:42 -0800 (PST)
X-Originating-IP: [2001:470:40ba:21:3ac4:8ae4:383f:9873]
In-Reply-To: <49509A0C-8978-43EE-A64C-820DBC854A9B@gmail.com>
References: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
	<CAHh2SOT14+cs7=UwNQSuo2Jk3XX3fCNgPLPtVRM9Ux2bjYX8wg@mail.gmail.com>
	<CAANLjFqCD0dN1MX08b7w2SvtMwLPC6dWBV2jXFbWFKrUforX2g@mail.gmail.com>
	<49509A0C-8978-43EE-A64C-820DBC854A9B@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Sat, 4 Mar 2017 09:34:42 -0700
Message-ID: <CAANLjFp9LyDdvP6bVyMMXjCg_z1aSnHoeH+0S9mdO_nJ5yr+ZA@mail.gmail.com>
Subject: Re: Menu for booting BTRFS snapshots
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Sat, 04 Mar 2017 16:34:46 -0000

On Sat, Mar 4, 2017 at 3:37 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
> =D0=9E=D1=82=D0=BF=D1=80=D0=B0=D0=B2=D0=BB=D0=B5=D0=BD=D0=BE =D1=81 iPhon=
e
>
>> 4 =D0=BC=D0=B0=D1=80=D1=82=D0=B0 2017 =D0=B3., =D0=B2 4:02, Robert LeBla=
nc <robert@leblancnet.us> =D0=BD=D0=B0=D0=BF=D0=B8=D1=81=D0=B0=D0=BB(=D0=B0=
):
>>
>>
>> menuentry 'RXE Snapshot' {
>>       load_env -f /snaps/rxe-boot/grub2/grubenv
>>       configfile /snaps/rxe-boot/grub2/grub.cfg
>> }
>>
>
> Grub.cfg as created by grub-mkconfig loads $prefix/grubenv which override=
s whatever you got from your other grubenv. $prefix does not change when yo=
u run different config.
>
> It is not the first time I see similar issue. I think grubenv should be s=
earched relative to current $config_directory, it is not as much property o=
f loaded binary, as property of current configuration.
>
> Could you try to change your snapshot grub.cfg this way and see if it hel=
ps? You can then remove explicit grubenv load.

When I woke up this morning, I thought, maybe I need to do load_env in
the new config instead of the menuentry of the old config. Then I saw
your response with the same thing. I thought about doing some fancy
detection stuff like 10_linux does to re-export $prefix, but decided
against that as I didn't want to mess with the detected root device at
boot. I didn't need any other things like password protected boot or
anything that could need an updated $prefix, so I just took the easy
way out and did this.

--- /root/00_header     2017-03-04 09:25:34.974046629 -0700
+++ /etc/grub.d/00_header       2017-03-04 09:27:06.479049038 -0700
@@ -45,8 +45,8 @@
 cat << EOF
 set pager=3D1

-if [ -s \$prefix/grubenv ]; then
-  load_env
+if [ -s /snaps/rxe-boot/grub2/grubenv ]; then
+  load_env -f /snaps/rxe-boot/grub2/grubenv
 fi
 EOF
 if [ "x$GRUB_BUTTON_CMOS_ADDRESS" !=3D "x" ]; then

That does exactly what I want. Thanks for the pointer.

>> # cat /mnt/btrfs/boot/grub2/grubenv
>> # GRUB Environment Block
>> saved_entry=3DRXE Snapshot
>> ###########################
>
> Grub-editenv list would be enough.

Didn't know about that command. Thanks.

----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

