Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XWDMi-00089A-6V
	for mharc-grub-devel@gnu.org; Mon, 22 Sep 2014 19:49:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47166)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDMg-000894-4C
	for grub-devel@gnu.org; Mon, 22 Sep 2014 19:49:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDMe-0005Yg-S1
	for grub-devel@gnu.org; Mon, 22 Sep 2014 19:49:54 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:51586)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michael.marineau@coreos.com>) id 1XWDMe-0005YH-LD
	for grub-devel@gnu.org; Mon, 22 Sep 2014 19:49:52 -0400
Received: by mail-wi0-f175.google.com with SMTP id r20so3894339wiv.2
	for <grub-devel@gnu.org>; Mon, 22 Sep 2014 16:49:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreos.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=NBvpiZ3dWUU8GRJDeGo752SpgmVth+eRSjVi2JJ45Hw=;
	b=jyJLafh9XcrzX0HAedVPZWGz4eWw0dwIKOF+NiA5KxMpVGjOQpLZ5lpLlEOz0g14Ds
	fBH1fluTGjmrcJpxg/pxajpdF9ympefcEeRCA7c9/UqZ/6WZwVt1XVUu3EAH/ST2h8Jh
	KVnVMekuHpuIZm+Jq2H3t1RZYzQdMvHxMLR94=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=NBvpiZ3dWUU8GRJDeGo752SpgmVth+eRSjVi2JJ45Hw=;
	b=gSxdUGR0U4ONl5hVS4s9CEFfeHtTZ5ydH8STOhCfakmZn0vQRmSoU9f5boRKcKplwL
	tFilw8bpgJg4Y/1MC8+GdeJLCdk/m4T12ENnvg3Q/mu9oh2xpsV1nCdnvgiUcJ6S8MP+
	Al8ESk9VwWbOEOR4TxHs2Hv40mXvDHpBXibEytnh02eD6Cvf8txxj4gFeyZIbVzRXFUk
	MrGVLM0mpFzeaHvEKaHaaZ5Qy/T2t25YakPTGobK9E7yz3r50QW6SRqjGuVd2YOEQKfB
	E/ikf2IKTKNd+CpprJ3vuVYwlTiM+qFI+Hg09D9RfMqJ2/gzhfxo8SgBZNBodOQqMUU+
	iiCQ==
X-Gm-Message-State: ALoCoQkNjHORTWWrIQ5QzgGY0+V56Gwnipk/6eNmnCsWh6Bel4a9dsKhJngUgQmdBOCEj58MC8D6
MIME-Version: 1.0
X-Received: by 10.180.208.13 with SMTP id ma13mr18559977wic.53.1411429786626; 
	Mon, 22 Sep 2014 16:49:46 -0700 (PDT)
Received: by 10.194.16.38 with HTTP; Mon, 22 Sep 2014 16:49:46 -0700 (PDT)
In-Reply-To: <5420AB89.9070204@gmail.com>
References: <1411412346-4003-1-git-send-email-michael.marineau@coreos.com>
	<20140922231957.18ebb350@opensuse.site>
	<CAGr1u3tXADU3ehWZTtUN42CLGYno4rAp1t9rYs8rT+ohsBf_KQ@mail.gmail.com>
	<5420AB89.9070204@gmail.com>
Date: Mon, 22 Sep 2014 16:49:46 -0700
Message-ID: <CAGr1u3tLFBCPbsU_4R2iDA9W=AvHibDRg5Q9PNDDJ70U=Ov+Wg@mail.gmail.com>
Subject: Re: [RFC PATCH] Add new partition type API and convert GPT type
	checks.
From: Michael Marineau <michael.marineau@coreos.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 22 Sep 2014 23:49:55 -0000

On Mon, Sep 22, 2014 at 4:06 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 22.09.2014 22:03, Michael Marineau wrote:
>> that is what I need to make use of and copying the code to re-read the
>> type field yet again felt silly. My final goal is actually a module
>> that will search for two partitions of the same type and select
>> between them based on some other metadata. Since searching by
>> partition type is already a common task in the grub code base
>> providing an API to do so seemed like a good starting point. Others
>> will likely find extending this to support label and uuid more useful.
>> For example with GPT the Linux kernel can use
>> "root=3DPARTUUID=3D<someuuid>" directly, unlike LABEL=3D or UUID=3D whic=
h must
>> be implemented in an initrd.
> Using partition type has proven to be unrelaiable in the past and grub2
> uses as little of it as possible. Why can't your goals be achieved with
> FS UUIDs?

I'm working on CoreOS which updates /usr via read-only filesystem
images, switching between using two different partitions in an A/B
setup. The UUID in the filesystem is set when the image is created and
has nothing to do with which of the two coppies of the filesystem I
want to boot. That information is instead in the partition table, both
/usr partitions have the same special type and a set of flags that
determine which of the two to try next. It is based on the scheme
ChromeOS uses except we only have /usr instead of root and kernel
partitions.

http://www.chromium.org/chromium-os/chromiumos-design-docs/disk-format#TOC-=
Selecting-the-kernel

Right now we implement this logic in an initrd and launch the final
kernel (which must match the /usr partition) via kexec. Instead I'm
moving that into a grub module because kexec does not work on many
platforms.

