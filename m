Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuTlO-0003Rp-Ay
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 12:16:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuTlM-0003Qn-9D
	for grub-devel@gnu.org; Sun, 04 Oct 2009 12:16:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuTlG-0003Pf-Pb
	for grub-devel@gnu.org; Sun, 04 Oct 2009 12:16:42 -0400
Received: from [199.232.76.173] (port=50913 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuTlG-0003Pc-L3
	for grub-devel@gnu.org; Sun, 04 Oct 2009 12:16:38 -0400
Received: from mail-pz0-f187.google.com ([209.85.222.187]:42934)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MuTlG-0002Jd-7f
	for grub-devel@gnu.org; Sun, 04 Oct 2009 12:16:38 -0400
Received: by pzk17 with SMTP id 17so2232915pzk.1
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 09:16:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ht9veywqmKKzV9uFzz7/SuFxt8s+mx30ebiJq2t24zk=;
	b=edNVhPSL+IFV8v0H8G4fhwIpqz+feVaWuhMqJZjAlX+nTzrsjAGmrxelUgAT+oz8LF
	0FTkteKdE1DpEoe+ww8onmZpdeNUCXKWl/+6OLE16ieGJ9A7nCkQTC1ZO8xutMPQTOTp
	qJtvbBRHh00d0fm7Uxdpd3++EUscYGssXeGg8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=UVlmUl0XqAm01mPXkBSKiJ/A2qIxamfsCIB1aB7gLGVeunxHX4A6gJKLr/r2OXi2+L
	kCeQI5/Zgy/MAyz6qdXJB7osOO2QQ8EFIv4lcEmAVfRvfkvsz3RdB3fRiW1JTJAt/dF9
	VsdTmk1GzOwnU+CMkYn0mfHBZKPJ1MlyTd11g=
MIME-Version: 1.0
Received: by 10.140.143.9 with SMTP id q9mr837260rvd.240.1254672996705; Sun, 
	04 Oct 2009 09:16:36 -0700 (PDT)
In-Reply-To: <2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910010753x14bcf8ete9ec36abfc5c5137@mail.gmail.com>
	<ca0f59980910010922gf2e793axe1b27ca85aa2cc19@mail.gmail.com>
	<a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
	<ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
	<a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
	<ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
	<a5d587fb0910040422y1b05dac8xe33fd3f5697d209c@mail.gmail.com>
	<ca0f59980910040654j4beecb79hcaad85ef1f23df6b@mail.gmail.com>
	<2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
Date: Mon, 5 Oct 2009 00:16:36 +0800
Message-ID: <ca0f59980910040916x6b7dff4ewb0d7d46a0975a36a@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 04 Oct 2009 16:16:44 -0000

On Mon, Oct 5, 2009 at 12:06 AM, richardvoigt@gmail.com
<richardvoigt@gmail.com> wrote:
>>> =A0- the border settings offer many options but I miss the option for
>>> =A0 - setting the text border explicitly to single/double border
>>> without using an image
>>
>> I think image is most flexible, who want ascii border in graphic mode
>> ? BTW, border in graphic mode doesn't necessary be full character
>> size, so text may not draw properly anyway. About the single/double
>> border, it's more suitable to config them using styles other that
>> property.
>
> Can't one obtain an N pixel solid border by using a parent panel with
> background =3D border color, and client panel just a few pixels smaller
> using the margin-positioning directives?
>
> This should give a border without needing a new set of commands, nor
> image files.

Hi,

You can use border_width, border_height and border_color property to
add a strip of solid color around a panel, no need to add another one.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


