Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HIbj5-0003ik-2J
	for mharc-grub-devel@gnu.org; Sat, 17 Feb 2007 21:24:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HIbj2-0003id-Fq
	for grub-devel@gnu.org; Sat, 17 Feb 2007 21:24:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HIbj1-0003iR-21
	for grub-devel@gnu.org; Sat, 17 Feb 2007 21:24:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HIbj0-0003iO-Uc
	for grub-devel@gnu.org; Sat, 17 Feb 2007 21:24:26 -0500
Received: from nz-out-0506.google.com ([64.233.162.231])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HIbj0-0005dd-LT
	for grub-devel@gnu.org; Sat, 17 Feb 2007 21:24:26 -0500
Received: by nz-out-0506.google.com with SMTP id s1so1218023nze
	for <grub-devel@gnu.org>; Sat, 17 Feb 2007 18:24:26 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=bV1HRbBz+JzGPhK7k+3+8sJQ7aD/ipg6/vwk3IlQz2LO62F0CX6nTGA8ejeqEJvuUJ14AT8ZSzsXELA1CoH9osdbOtmdNMq4SePKIQiiJdlQSthPorLtbo4LHp5M4S6SQyFAzcSV/pT0A9pIiOoULPkuVA13gOMXa+lUkra1pGs=
Received: by 10.65.200.14 with SMTP id c14mr7275460qbq.1171765466207;
	Sat, 17 Feb 2007 18:24:26 -0800 (PST)
Received: by 10.64.125.13 with HTTP; Sat, 17 Feb 2007 18:24:26 -0800 (PST)
Message-ID: <9f50a7a00702171824m2810deb9v2635749543339a56@mail.gmail.com>
Date: Sat, 17 Feb 2007 20:24:26 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <9f50a7a00702141511w51ef76b9q742f6e6604ad2355@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_13597_14373945.1171765466159"
References: <9f50a7a00702112342n1fcac32dxe159527f6f0fcc43@mail.gmail.com>
	<200702142104.40157.okuji@enbug.org>
	<9f50a7a00702141511w51ef76b9q742f6e6604ad2355@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] Fix probing for root on i386-pc where grub files are on
	same file system as root filesystem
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
X-List-Received-Date: Sun, 18 Feb 2007 02:24:28 -0000

------=_Part_13597_14373945.1171765466159
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

So on Fedora and other Redhat systems /dev/root is an actual device
node (in this case my root partition is sda1):

[root@localhost grub2]# ls -l /dev/root
brw------- 1 root root 8, 1 Feb 17 13:11 /dev/root
[root@localhost grub2]# ls -l /dev/sda1
brw-r----- 1 root disk 8, 1 Feb 17 13:12 /dev/sda1

The problem here is once grub sees this it has no idea what /dev/root
is so it cannot properly resolve it to /dev/sda1. So the best thing to
do is if you see /dev/root to just move on until you find the device
node with the real name.

Attached is the patch..along with a change log.

Signed-off-by: Jerone Young <jerone@gmail.com>


On 2/14/07, Jerone Young <jerone@gmail.com> wrote:
> Interesting. I will try this again. I was working with I believe
> fedora core 6. I noticed this was happening. It is not a symlink on
> fedora core 6. This may have something to do with udev.
>
> On 2/14/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> > On Monday 12 February 2007 08:42, Jerone Young wrote:
> > > This patch fixes the situation with i386-pc where grub-probe &
> > > grube-setup are searching for the root fs for grub files  and they
> > > happen to be on the same file system as the root ("/") filesystem. If
> > > this is the case if when probing /dev , if the partition is a sd* it
> > > will not find it because it will find /dev/root first (this is a
> > > mistake).
> >
> > I don't understand. In my system, /dev/root is a symlink, and find_root_device
> > skips symlinks. Why does any problem happen?
> >
> > Thanks,
> > Okuji
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>

------=_Part_13597_14373945.1171765466159
Content-Type: text/x-patch; name=grub2-root-probe-fix.patch; 
	charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_eyauvr1x
Content-Disposition: attachment; filename="grub2-root-probe-fix.patch"

ZGlmZiAtciBjY2E1NjVmM2MzOTggdXRpbC9pMzg2L3BjL2dldHJvb3QuYwotLS0gYS91dGlsL2kz
ODYvcGMvZ2V0cm9vdC5jCVN1biBGZWIgMTEgMDk6NDg6MzYgMjAwNyAtMDYwMAorKysgYi91dGls
L2kzODYvcGMvZ2V0cm9vdC5jCVN1biBGZWIgMTEgMTk6MDI6MDAgMjAwNyAtMDYwMApAQCAtMTky
LDYgKzE5MiwxMyBAQCBmaW5kX3Jvb3RfZGV2aWNlIChjb25zdCBjaGFyICpkaXIsIGRldl90CiAJ
ICBzdHJpcF9leHRyYV9zbGFzaGVzIChyZXMpOwogCSAgZnJlZSAoY3dkKTsKIAorCSAgLyogL2Rl
di9yb290IGlzIG5vdCBhIHJlYWwgYmxvY2sgZGV2aWNlIGtlZXAgbG9va2luZywgdGFrZXMgY2Fy
ZQorCSAgICAgb2Ygc2l0dWF0aW9uIHdoZXJlIHJvb3QgZmlsZXN5c3RlbSBpcyBvbiB0aGUgc2Ft
ZSBwYXJ0aXRpb24gYXMKKwkgICAgIGdydWIgZmlsZXMgKi8KKworCSAgaWYgKHN0cmNtcChyZXMs
ICIvZGV2L3Jvb3QiKSA9PSAwKQorCQljb250aW51ZTsKKwogCSAgaWYgKGNoZGlyIChzYXZlZF9j
d2QpIDwgMCkKIAkgICAgZ3J1Yl91dGlsX2Vycm9yICgiQ2Fubm90IHJlc3RvcmUgdGhlIG9yaWdp
bmFsIGRpcmVjdG9yeSIpOwogCg==
------=_Part_13597_14373945.1171765466159
Content-Type: text/x-patch; name=ChangeLog.patch; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: base64
X-Attachment-Id: f_eyauvxjq
Content-Disposition: attachment; filename="ChangeLog.patch"

ZGlmZiAtciBlNmUxNWJiMmRhNWMgQ2hhbmdlTG9nCi0tLSBhL0NoYW5nZUxvZwlTYXQgRmViIDE3
IDE2OjMxOjMwIDIwMDcgLTA2MDAKKysrIGIvQ2hhbmdlTG9nCVNhdCBGZWIgMTcgMjA6MjI6NTMg
MjAwNyAtMDYwMApAQCAtMSwzICsxLDcgQEAgMjAwNy0wMi0xMiAgSG9sbGlzIEJsYW5jaGFyZCAg
PGhvbGxpc0BwZQorMjAwNy0wMi0xNyAgSmVyb25lIFlvdW5nIDxqZXJvbmVAZ21haWwuY29tPgor
CSogdXRpbC9pMzg2L3BjL2dldHJvb3QuYzogVXBkYXRlIHNvIHRoYXQgaWYgcm9vdCBkZXZpY2Ug
aXMgL2Rldi9yb290CisJICBjb250aW51ZSBvbiBhbmQgbG9vayBmb3IgZGV2aWNlIG5vZGUgd2l0
aCByZWFsIGRldmljZSBuYW1lLgorCiAyMDA3LTAyLTEyICBIb2xsaXMgQmxhbmNoYXJkICA8aG9s
bGlzQHBlbmd1aW5wcGMub3JnPgogCiAJKiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUu
aDogVXBkYXRlIGNvcHlyaWdodC4K
------=_Part_13597_14373945.1171765466159--


