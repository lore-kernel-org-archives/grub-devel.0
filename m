Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhRxG-0003MV-0E
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 13:15:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhRxD-0003M0-W5
	for grub-devel@gnu.org; Tue, 16 Feb 2010 13:15:24 -0500
Received: from [140.186.70.92] (port=35596 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhRxD-0003Lq-7g
	for grub-devel@gnu.org; Tue, 16 Feb 2010 13:15:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhRxC-0008Fh-NG
	for grub-devel@gnu.org; Tue, 16 Feb 2010 13:15:23 -0500
Received: from fg-out-1718.google.com ([72.14.220.152]:22643)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhRxC-0008Fc-H1
	for grub-devel@gnu.org; Tue, 16 Feb 2010 13:15:22 -0500
Received: by fg-out-1718.google.com with SMTP id 19so71966fgg.12
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 10:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=c29/+beZbGISoncbJ7XTrNXkZ6ILSePAVf3JwGdyJUg=;
	b=duGlnZSHRkl753DKHD4iEh4VFWrKQArXkkZDM2XmPJ3W1uh4SshamUqu1o44uSPrkG
	bEdqttJv963rwBbvxhrLfKoOhOZP5RfKds1H21QAgCQefhtsikySPQ0914l9XgeMJESk
	3P1yUi8x76kyR96ZdBDiWNavagmAgHr3IK1EA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ftjw2DM044/xLq6X/pbyKCvT4RfpuDKVgllx79bBhcJ6zPQuPCZwJDykT9OqkVDhVa
	OiM47CLWBwQJzXUdHq2HElNd2/XKqmP9pcKpEobD9ZhpSZWA5DbY6Y2nP0xSRM0a80jA
	Se0NZjcUofzhNLFI7BALmmZegXPEy66dJtrJY=
MIME-Version: 1.0
Received: by 10.239.187.132 with SMTP id l4mr685904hbh.87.1266344121268; Tue, 
	16 Feb 2010 10:15:21 -0800 (PST)
In-Reply-To: <4B7ADDF6.3090500@isaac.cedarswampstudios.org>
References: <a5d587fb0908280103s1aa2dc21gf0f6363d3bbdec6d@mail.gmail.com>
	<4B736F82.7010005@gmail.com>
	<a5d587fb1002110219x13bff081td17c4e8ae9d0cb0a@mail.gmail.com>
	<4B742B70.3080303@gmail.com>
	<a5d587fb1002130929q42ec9b5exa560098a0087c552@mail.gmail.com>
	<4B7A9075.9050400@gmail.com>
	<a5d587fb1002160752x62ed5780mfd176230b91c2a50@mail.gmail.com>
	<4B7ADDF6.3090500@isaac.cedarswampstudios.org>
Date: Tue, 16 Feb 2010 12:15:21 -0600
Message-ID: <2e59e6971002161015v55254370y6e3c84cd20126d50@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Framebuffer rotation patch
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
X-List-Received-Date: Tue, 16 Feb 2010 18:15:24 -0000

On Tue, Feb 16, 2010 at 12:03 PM, Isaac Dupree
<ml@isaac.cedarswampstudios.org> wrote:
> On 02/16/10 10:52, Michal Suchanek wrote:
>>>
>>> enum allows it just fine
>>
>> Not here:
>>
>> typedef enum t1 { BTI1 =3D 1,
>
> typo, should be "BIT1". then it works. (In C. =C2=A0Also remember not to =
get
> confused by the fact that it doesn't work in C++, for type-related reason=
s

Says who?

Comeau is perfectly happy with this code, in strict C++ mode:

enum flags
{
  BIT1 =3D 1,
  BIT2 =3D 2,
  BIT12 =3D BIT1 | BIT2
};

int main(int argc, char** argv) { return 0 ; }


