Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGkqq-0005iu-Ov
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGkqo-0005hn-JR
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGkqn-0005hA-T3
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:25 -0500
Received: from [199.232.76.173] (port=38142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGkqn-0005h7-Ky
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:25 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:63351)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NGkqn-000795-FJ
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:58:25 -0500
Received: by fg-out-1718.google.com with SMTP id l26so575970fgb.12
	for <grub-devel@gnu.org>; Fri, 04 Dec 2009 18:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=n/kPk9lmCDHqZxrrVCrtvOj5qjz4TP1ijMlrI7K3Xuc=;
	b=KxxanOvSD/1P+D7n5QMcnsHHowYAli/Fugtn7VQKXZ8/NZx36GM3X0pk+PftyA7rW+
	KlhLDOwWbZrXSygU40SpLmpf4jN1K70/JvKKpKqvmMYkHNAnDTOsplh7ZqP82KFo1g/q
	yN33ZkICz1tA7owlhgAgpetqX6XKtzp00aVos=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bk33El3FWPgePYL+X1rQ08r0R42EMM4D1Ap+PZq7mhoD5gyVtmGeApw9SyL4g916/p
	7iXtNVxrF4MmzGBnr2990wiH6Sy49WBUEFkvwon3hmDJ+v/FKkpLsaDInskmq9lCHdDj
	kLQYnxhnsxO5yY0eDb/AGrxPe2errPDlHBg78=
MIME-Version: 1.0
Received: by 10.239.144.129 with SMTP id o1mr440114hba.62.1259981903517; Fri, 
	04 Dec 2009 18:58:23 -0800 (PST)
In-Reply-To: <20091205022656.GC2958@turki.gavron.org>
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com> <20091203180151.GH23641@turki.gavron.org>
	<4B181E7F.7030809@gmail.com> <20091203222523.GA2969@turki.gavron.org>
	<4B184135.2090402@gmail.com> <20091205022656.GC2958@turki.gavron.org>
Date: Fri, 4 Dec 2009 20:58:23 -0600
Message-ID: <2e59e6970912041858i118818eyb3bc1e1e7a06c2f2@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [solved] Re: USB device not seen by grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 02:58:26 -0000

On Fri, Dec 4, 2009 at 8:26 PM, Chris Jones <cjns1989@gmail.com> wrote:
> On Thu, Dec 03, 2009 at 05:52:37PM EST, Vladimir '=CF=86-coder/phcoder' S=
erbinenko wrote:
>
> [..]
>
>> This is just module loading. I guess your terminal is slow which causes
>> an enormous slowback when loading module. You can using
>
>> debug=3Dusb,uhci,ohci
>> instead of
>> debug=3Dall
>
> I was able to boot the partition I had copied over to the USB stick after
> this:
>
> grub:> debug=3Duhci,ohci,usbms
> grub:> insmod uhci
> grub:> insmod usbms
> grub:> debug=3D
>
> Why do I have to enable tracing to make it work?

Yesterday Vladimir wrote:

(quote)
There is an issue that somewhere grub misses a delay between uhci
commands. When enabling debug=3Dall this hang goes away. My laptop has
this issue too. I hope to have time soon to fix it
(/quote)

This makes a lot of sense, the UHCI controller may require some time
for processing certain commands before it can accept the next one, and
tracing slows things down enough to let the controller catch up.  It's
a very good sign (for having a fix soon) that one of the major
programmers has not only reproduced the problem but is affected by it.


