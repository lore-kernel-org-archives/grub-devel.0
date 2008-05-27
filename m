Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K12jD-0000Cp-Vc
	for mharc-grub-devel@gnu.org; Tue, 27 May 2008 13:12:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K12jC-0000CL-Ha
	for grub-devel@gnu.org; Tue, 27 May 2008 13:12:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K12jB-0000C7-ID
	for grub-devel@gnu.org; Tue, 27 May 2008 13:12:49 -0400
Received: from [199.232.76.173] (port=57895 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K12jB-0000C4-CQ
	for grub-devel@gnu.org; Tue, 27 May 2008 13:12:49 -0400
Received: from drak.ucw.cz ([212.71.128.78]:50370)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ebik@drak.ucw.cz>) id 1K12jA-0002Nd-U0
	for grub-devel@gnu.org; Tue, 27 May 2008 13:12:49 -0400
Received: from drak.ucw.cz (localhost [127.0.0.1])
	by drak.ucw.cz (Postfix) with ESMTP id 0CACE2D
	for <grub-devel@gnu.org>; Tue, 27 May 2008 19:12:47 +0200 (CEST)
Received: from prg1-v-8-38.static.adsl.vol.cz ([88.146.1.38])
	(SquirrelMail authenticated user ebik) by drak.ucw.cz with HTTP;
	Tue, 27 May 2008 19:12:47 +0200 (CEST)
Message-ID: <52715.88.146.1.38.1211908367.squirrel@drak.ucw.cz>
In-Reply-To: <ed88bdf20805270629t1144bedesf201b8fa12230cf3@mail.gmail.com>
References: <ed88bdf20805230650j6540449h34a7d53eb9e33a7e@mail.gmail.com>
	<48372C9C.9070005@nic.fi>
	<ed88bdf20805270629t1144bedesf201b8fa12230cf3@mail.gmail.com>
Date: Tue, 27 May 2008 19:12:47 +0200 (CEST)
From: =?iso-8859-2?Q?Tom=E1=B9_Ebenlendr?= <ebik@drak.ucw.cz>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.5.1
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-2
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] Grub2 lock and password implementation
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
X-List-Received-Date: Tue, 27 May 2008 17:12:50 -0000


Dne 27 Kv=ECten 2008, 15:29, Julien Ranc napsal(a):

> e) multiple users
>
> The implementation I proposed does not cop very well with multiple
> user/groups needs. However, it could be handled by a "multiuser" module=
,
> which would in turn defer authentication work to other specialized modu=
les
> (like md5 for example). It assumes that ALL users
> log in with the same method?. which is quite plausible I think.

I would like to say something on this. First of all I don't think that AL=
L
users want to log with the same method. Assume some school environment:
The administrator want access to the grubs command line and there are man=
y
smart students so he has some hw method to authenticate (just for better
safety). Then there is the service of computer laboratory. They are
allowed to boot system on CD or usb-stick, because some students have
projects that need to boot something special (These students have some
permit by school, and they authenticate themself to the lab service peopl=
e,
e.g, visually). The lab service logs in just using md5 (assume crypted
partitions, so the system from usb stick cannot read data on it). And als=
o
there are ordinary students. They want to turn the machine on and use the
preconfigured booting method, without any password.

Yes it is marginal type of use. And in fact the single-user authetication
command, together with scripting can handle this environment.

Moreover multi-method configuration may be unsecure if configured in wron=
g
way. So I elaborated more on some methods how to use multiple methods
to authenticate.

The multi-method authentication can be done e.g. in following ways

1.) menu + single-method authentication
      This needs only allowing single-method authentication to ABORT.
      The return value (if authenticated/who authenticated) should be
      testable by grub scripting support.
      Moreover, we need no usernames here if the underlying authenticatio=
n
      metods does not need them. Thus this case is as secure as underlyin=
g
      methods.

2.) authentication defined by username (scripting + single-method)
      Here user must give his user name. Script then decides the method
      by given username. - Here we want to have some test if user is
      in set defined by the method. - Note that some methods does not all=
ow
      user testing to increase security (this may be the case of e.g. LDA=
P)

3.) username + password + trying all methods
      Assume we autheticate both by local passwd file and by LDAP.
      Both methods require username and password. This must be properly
      configured: if we try network first with plain passwords, we will
      send local passwords to the network server which is unsecure.

4.) Event system:
      Most difficult, may be we wan't implement this.
      Here grub displays some preconfigured menu or whatever and besides
      waiting for keyboard input it also waits for insertion of smartcard=
s
      and takes actions accordingly.

So we need to allow the authentication to abort, then we are able to
use the cae 1 even without multi-user. In fact this method is sufficient
and I write here the other methods only for consideration.

For the case 2, we need to be able to ask for the username, assign it to
some variable and then call various grub commands including
the authentication command itself.

The example of a grub script in bash like language:

false
while (LAST_COMMAND_FAILED) do
  read USERNAME
  if login -user $USERNAME -method passwd -file (hd1,1)/passwd.txt -exist=
s
    then
      login -user $USERNAME -method passwd -file (hd1,1)/passwd.txt
     else
      login -user $USERNAME -method LDAP -server 1.2.3.4 ...
   fi
done

Case 3 can be implemented in two ways:
a)
  loginmulti -method passwd -file (hd1,1)/passwd.txt -or -method LDAP ...
b)
  false
  while (LAST_COMMAND_FAILED) do
    USERNAME=3D""
    login -method passwd -file (hd1,1)/passwd.txt -savefailedcredentials
    login -user $USERNAME -pass $PASSWORD -method LDAP -server ...
    PASSWORD=3D""
  done

I think that case 4 is too heavy to implement in boot manager, but maybe
someone don't think so. It will be also interesting to look at libpam,
how it deals with multiple methods when logging into the system.

The loginmulti command for case 3 and maybe case 4 should be always
implementable provided that the modules export apropriate symbols.

Note that login command should always save at least username of positivel=
y
authenticated user to variable, so that scripting support may then take
apropriate actions (e.g. pass the username to booted system). It will be
also nice when autheticating e.g. by kerberos, to pass the kerberos ticke=
t
to the system that we boot later, so the user needs not to authenticate
twice (for grub and for operating system).

--=20
                            Tomas Ebenlendr
                            http://drak.ucw.cz/~ebik



