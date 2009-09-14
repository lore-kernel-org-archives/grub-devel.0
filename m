Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnISs-0002Mt-7d
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 16:47:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnISq-0002ME-78
	for grub-devel@gnu.org; Mon, 14 Sep 2009 16:47:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnISo-0002Le-Ja
	for grub-devel@gnu.org; Mon, 14 Sep 2009 16:47:55 -0400
Received: from [199.232.76.173] (port=44042 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnISo-0002LP-EY
	for grub-devel@gnu.org; Mon, 14 Sep 2009 16:47:54 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:6807)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MnISn-0003TT-It
	for grub-devel@gnu.org; Mon, 14 Sep 2009 16:47:53 -0400
Received: by fg-out-1718.google.com with SMTP id 22so968135fge.12
	for <grub-devel@gnu.org>; Mon, 14 Sep 2009 13:47:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=V0q2GEpn8dAuaoQM2j4GdcCb8vMiE4J6xGy7DcpORA0=;
	b=aUlgiHDO2C1mvMfBE1xnOl902WAfSNLZgJeF1k5nL6MjCVlLB75VJw+9TF2v3Wd72/
	Lc69lF/TuqapCFcovVkWF097BgE5al7U+Wk8kT79kEUNMH7mhHVxWyW2b/BmkF7wy5ja
	dLtj7aEHjGxcJoojPnWaOas/lxKEuPhRYck6c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=m/21xi+RP+lzxzC1/Ok2AbLq0pjCIMzLArThOg3Npq9kgzDh6m/7r37wV+fCali/ph
	3w9me27Wk6T7taTKPx+XE8pYbino/oPNoJSdB8niBQFynxkct6u0W7JWG10E3fcDZRc7
	VhJpwrR3dTVBOx9cB/wUjanYDDgkF1fzJX3CU=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.169.25 with SMTP id r25mr1622762fge.17.1252961272652; Mon, 
	14 Sep 2009 13:47:52 -0700 (PDT)
In-Reply-To: <b1ebdcad0909141312m1ed21f9agabf982660c6ede66@mail.gmail.com>
References: <1252505468.2998.16.camel@fz.local>
	<alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090911131709.GC7959@thorin>
	<alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090912125452.GB11249@thorin>
	<alpine.GSO.2.00.0909131353150.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090914153226.GA25403@thorin>
	<b1ebdcad0909141157p5d4fb743o14b807f56b35b3d8@mail.gmail.com>
	<1252955497.4336.5.camel@mj>
	<b1ebdcad0909141312m1ed21f9agabf982660c6ede66@mail.gmail.com>
Date: Mon, 14 Sep 2009 22:47:52 +0200
X-Google-Sender-Auth: 6762a7ab44b4fdb7
Message-ID: <a5d587fb0909141347p307f78e9kaee494b3c2fb4e2b@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: About firmware facilities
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
X-List-Received-Date: Mon, 14 Sep 2009 20:47:56 -0000

2009/9/14 Brendan Trotter <btrotter@gmail.com>:
> Hi,
>
> On Tue, Sep 15, 2009 at 4:41 AM, Pavel Roskin <proski@gnu.org> wrote:
>> On Tue, 2009-09-15 at 04:27 +0930, Brendan Trotter wrote:
>>> Hi,
>>>
>>> On Tue, Sep 15, 2009 at 1:02 AM, Robert Millan <rmh@aybabtu.com> wrote:
>>> > Well, you have the freedom to disagree with anything we do and bring =
your
>>> > customized GRUB to a different direction :-)
>>> >
>>> > Anyhow, my priority for GRUB is strong driver-based support. =C2=A0We=
 could recruit
>>> > someone to develop the framework in next year's GSoC (unless somebody=
 steps
>>> > in, of course).
>>>
>>> Why stop there?
>>>
>>> If proprietory ethernet ROMs aren't good enough, then what about
>>> proprietory SCSI ROMs, and proprietory firmware/BIOS?
>>
>> We are already doing it. =C2=A0There is functional ATA support, USB supp=
ort
>> is under development.
>
> But, are you doing it for valid technical reasons?
>

Many BIOSes are undeniably broken without any upgrade path provided by
the original hardware manufacturer.

On the hand, many more BIOSes are usable.

If you think of the BIOS as a part of the hardware then the question
is if there is value in supporting broken hardware. There are also
numerous bugs in the silicon of many (probably most) PCs which are
worked around in drivers or by not using a particular hardware
feature.

It may be more practical to throw away a piece of deficient or
sub-spec hardware if it is easily replaced but many people are in a
situation when they have dozens of systems with a particular defect.

Using native ATA drivers in a boot loader might be good way around
problems with BIOS drive size limitations and the like or it may just
bring different problems. We will know only when grub2 is widely
deployed on a wide variety of systems.

However, it is necessary to keep in mind that the firmware might be
able to initialize and use obscure devices for which grub does not
have drivers and on which more traditional boot loaders would work. Be
it disks, networking devices or anything else.

Thanks

Michal


