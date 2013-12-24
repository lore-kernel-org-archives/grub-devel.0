Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvMgm-0002B2-R4
	for mharc-grub-devel@gnu.org; Tue, 24 Dec 2013 02:46:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMgk-00029F-F9
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:46:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMgj-0002ff-J0
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:46:02 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:50364)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VvMgj-0002fZ-CD
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:46:01 -0500
Received: by mail-we0-f177.google.com with SMTP id u56so5728540wes.36
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 23:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=yF6ueybVrIhp3aaR6IwU4WHwM+ayvFuLj60z/DC7vQA=;
	b=Q7spG2nVaOAJNtZqQFdrwYuUdcJbhj4cseiS9aKZGgbJJXj+LqxVCYnk8Bo2lTuQPf
	BgZXkogvOyNz/EFY8d3dg9qoht3lSS/5bF+qmPdSAjHnSdkzZLxV2aZootcIq2S3iFqW
	oPxVCqgqhDeUY6ZCQf9udBZIZGkGYnhnOeh27N7jLEK0wyYMjWmm7TcWB0H19E6Y/s9m
	nAZZ2TbnfEmsC2kypxe4A0leVwv4gbZQjj1tIp2hvSlQTeKF7Ozs8nkSyb7Le2RwZnjj
	9MH2wiLisH6ZR/IpCNasPNeSpo5i6pa4QObyZezsIDgAuzORNaU5Sd+9Fhd8FEVrHdh3
	noKg==
MIME-Version: 1.0
X-Received: by 10.194.80.137 with SMTP id r9mr433996wjx.88.1387871160413; Mon,
	23 Dec 2013 23:46:00 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 23 Dec 2013 23:46:00 -0800 (PST)
In-Reply-To: <CAOx4COXRmpQvgJm-M9AN8NwSkS_GVR5pEMG2WS57k=9-ijg3+Q@mail.gmail.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<089F5D53-DF80-44BD-A163-2FB5D489C969@colorremedies.com>
	<52B928D0.5060405@gmail.com>
	<CAOx4COXRmpQvgJm-M9AN8NwSkS_GVR5pEMG2WS57k=9-ijg3+Q@mail.gmail.com>
Date: Tue, 24 Dec 2013 11:46:00 +0400
Message-ID: <CAA91j0VRKPnXC403CGqS-A=k93g1WPS7KTPVwecy0c8+w0sZaA@mail.gmail.com>
Subject: Re: booting btrfs
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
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
X-List-Received-Date: Tue, 24 Dec 2013 07:46:03 -0000

On Tue, Dec 24, 2013 at 11:28 AM, Michael Chang <mchang@suse.com> wrote:
>
> And very thankful for the "$1" magic, it heals my headache of variable
> assignment per each (sub)menu entries.
>

"$1" is always menu entry title, you probably mean "$2" :)

