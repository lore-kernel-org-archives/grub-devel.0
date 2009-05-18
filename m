Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5rYE-0004iC-4A
	for mharc-grub-devel@gnu.org; Sun, 17 May 2009 21:21:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5rYC-0004i6-1k
	for grub-devel@gnu.org; Sun, 17 May 2009 21:21:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5rY6-0004hq-Kr
	for grub-devel@gnu.org; Sun, 17 May 2009 21:21:54 -0400
Received: from [199.232.76.173] (port=37243 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5rY6-0004hn-Fa
	for grub-devel@gnu.org; Sun, 17 May 2009 21:21:50 -0400
Received: from mail-gx0-f176.google.com ([209.85.217.176]:53666)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1M5rY6-0001ie-8G
	for grub-devel@gnu.org; Sun, 17 May 2009 21:21:50 -0400
Received: by gxk24 with SMTP id 24so6315513gxk.18
	for <grub-devel@gnu.org>; Sun, 17 May 2009 18:21:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=746J1GveZcrSkSBDC5LpJXX8OyK1BOw1dl70r+4vkS0=;
	b=bD/kznGqhMJWavmJ/B6sCiGcrUMDBMV8aFjdoncclR//HxrEgO77S+lrPiXTi+1nYP
	5vzWM8k9/7Gj17yDh9uto6w4mAHPmkWYaMGX0Ra0K80ZkzAMy52INP0iAzzWWlf7hwN7
	U6Z3AR2jFYFAANuIXydnhBBQv0n8133kCzPyA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PaGh3cps8HfFRc0KZ8zdu7ic4yXvwRxyseCS7LfEcFfbcsqtEjpgnu0KE6v2yjvDAw
	jxnM0aEmG2V1tQxpcoGzZJqVRdqpSF3IQ/LoUWCj1fAbAkf7wQcfq9Qv4S2HE7kyZOpT
	7vqnpXp6xZYEdjUs+jkZ5z/B+jaWvzJcNq2yQ=
MIME-Version: 1.0
Received: by 10.90.113.11 with SMTP id l11mr5376061agc.117.1242609709410; Sun, 
	17 May 2009 18:21:49 -0700 (PDT)
In-Reply-To: <4A108338.9000302@earthlink.net>
References: <4A107F87.2020009@earthlink.net> <4A108338.9000302@earthlink.net>
Date: Mon, 18 May 2009 09:21:49 +0800
Message-ID: <b6a2187b0905171821v5d3dcd59h54ee5867901efe17@mail.gmail.com>
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Still getting segmentation fault!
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
X-List-Received-Date: Mon, 18 May 2009 01:21:56 -0000

On Mon, May 18, 2009 at 5:35 AM, BandiPat <magicpage91@earthlink.net> wrote=
:
> BandiPat wrote:
>>
>> root[Y]# grub-install /dev/sda --recheck
>>
>> /usr/sbin/grub-install: line 307: =A0 478 Segmentation fault $grub_setup
>> ${setup_verbose} ${setup_force} --directory=3D${grubdir}
>> --device-map=3D${device_map} ${install_device}

Same error here. Reverting back to git prior to May 05 fixes the issue.

Thanks,
Jeff.


